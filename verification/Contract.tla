---- MODULE Contract ----
\* sync: 6ae0b5c1e9624ccb23b3c5a13ee8e79e795f0bb6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6ae0b5c
\* anchor accepted: verification/model.k:5@6ae0b5c
\* anchor post: verification/model.k:5@6ae0b5c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,5,6}
Observed == {1,2,5,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6ae0b5c
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
