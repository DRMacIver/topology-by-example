---
property: has-nontrivial-convergent-sequence
value: true
when: [nonempty]
status: lean
lean: TopologyByExample.PowerRows.has_sequence
lean_proof: "TopologyByExample.PowerRows.has_sequence m A"
---
Every row depending only on $x\cap n$ for some finite $n$ occurs
in $M$. A single condition prescribes its values on the $2^n$ cones
of height $n$.

In particular, the zero row occurs, as does the indicator of
$\{x\in J:x\cap(n+1)=\{n\}\}$ for each $n<\omega$. These cones are
pairwise disjoint and nonempty. Their indicators are distinct and
converge pointwise to the zero row. The corresponding constant tuples
give the required sequence in the power. $\blacksquare$
