---
value: true
status: lean
lean: instance
---
## Proof

Suppose $S$ contains the children and all the test fans of every vertex
in $S$, and $\{i:a_i\in S\}\in\mathcal F$. Let $V$ be clopen in $S$
and $w\in V$. On each test fan at $w$, membership in $V$ agrees at the
foot and at $q$ by the [quasi-component property](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
Consequently the binary function $1_V\circ r_w$ on $r_w^{-1}(S)$
preserves limits of sequences from $B$. By the
[cube extension argument](../sequential-bridge-tree/biconnected.md)
it extends continuously over $P$. Since the marks converge to $p$ along
$\mathcal F$, the apexes in $V$ have indices in $\mathcal F$.
Two disjoint nonempty clopen sets are therefore impossible. This proves
connectedness for $S$, in particular for the whole space.

Now remove the apexes indexed by any $D\in\mathcal F$. To see that
the remainder is totally disconnected, give apexes depth zero,
children depth one more than their parent and new fan points depth two
more than their parent. The binary labels of the
[sequential bridge tree](../sequential-bridge-tree/biconnected.md)
extend by giving each fan the label of its attaching child.
They separate any two remaining apexes, and separate a child from
any distinct child of at most its depth or a point of smaller depth.
Indeed the detector for a defective point can vanish on the centre,
all marks and a specified different defective point. Use this detector
at the chosen parent with zero labels at all earlier stages.

For a new fan point of maximal depth in a pair, map to the punctured
fan itself. Use the identity on its fan, give all apexes value $q$,
and let a child inherit the value of its parent if its cube label is
one at $D$, taking $q$ otherwise. On other fans use the value of the
attaching child throughout. The exceptional attaching child has value
$q$, as all earlier stages do. This map is continuous on the remainder.
Indeed the coordinate at $D$ is one at the centre and zero on every
surviving mark, and the exceptional fan changes just one term of a test.
The map separates the pair and the punctured fan is totally disconnected.

Thus every nondegenerate connected subset contains apexes with indices
in $\mathcal F$, so any two such subsets meet. $\blacksquare$
