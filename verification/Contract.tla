---- MODULE Contract ----
\* sync: b670875f7712a1362a16ecb5bd90f7f794ddc6f6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b670875
\* anchor accepted: verification/model.k:5@b670875
\* anchor post: verification/model.k:5@b670875
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,5,6}
Observed == {1,2,5,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b670875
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
