---- MODULE Contract ----
\* sync: 01cd745ab1fca181b61664b7f3efa430ae4f0923
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@01cd745
\* anchor accepted: verification/model.k:5@01cd745
\* anchor post: verification/model.k:5@01cd745
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@01cd745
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
