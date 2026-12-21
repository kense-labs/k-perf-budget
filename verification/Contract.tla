---- MODULE Contract ----
\* sync: 03763da04e37196790914615a92b70c2ac13c22f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@03763da
\* anchor accepted: verification/model.k:5@03763da
\* anchor post: verification/model.k:5@03763da
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11}
Observed == {10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@03763da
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
