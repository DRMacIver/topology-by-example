---
value: true
status: lean
lean: instance
---
## Proof

For an open cover $(U_i)$ give each point $x$ nonempty finite sets
$L(x)\subseteq H(x)\subseteq\{i:x\in U_i\}$. We require the sets
$\{x:i\in L(x)\}$ and $\{x:H(x)\subseteq K\}$ to be open for each $i$
and every index set $K$. Then the first sets form a refining open cover.
The second set for $K=H(x)$ is a neighbourhood of $x$ meeting only
members indexed by $H(x)$.

At each apex and child choose one covering index for both sets.
Process the test fans at a vertex once its own labels are known.
At a foot use the lower set of the test limit for both sets whenever
all those indices cover the foot. Otherwise choose one covering index
for both. This enforces the required openness along the sequences,
since each lower set is finite.

On each fan the two prescribed points have equal lower and upper sets
at each point. For each finite nonempty set $D$ of indices intersect
the corresponding cover elements on the fan and remove each prescribed
point whose label differs from $D$. These open sets cover the fan.
By metrizability take a locally finite open refinement and shrink it
to an open cover with each closure inside the corresponding original
set. At each point take the union of the labels $D$ of the shrunken
sets containing it for $L$, and use their closures for $H$.
This gives the prescribed labels. Openness of the upper condition
follows because the excluded closures form a locally finite family.
Thus both conditions hold on every fan and along every test. $\blacksquare$
