---
value: true
status: lean
lean: TopologyByExample.FilippovDisk.perfectlyNormalSpace
lean_proof: TopologyByExample.FilippovDisk.perfectlyNormalSpace required_pos_ch
---
## Proof

Since $F(L)$ is [compact](compact.md) and [Hausdorff](t2.md), it is regular. By the theorem that
[regular hereditarily Lindelöf spaces are perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md),
it suffices to show that $F(L)$ is hereditarily Lindelöf, for which it is enough to show that every
open cover $\mathcal{U}$ of an open subset $W \subseteq F(L)$ has a countable subcover.

Fix a countable base $\mathcal{B}_D$ for $\overline{D}$ and a countable base $\mathcal{B}_{S^1}$
of nonempty open sets for $S^1$. For each $B \in \mathcal{B}_D$ such that $\pi^{-1}(B)$ is
contained in some member of $\mathcal{U}$, choose one such member $U_B \in \mathcal{U}$. This
countable subfamily covers every point $(q, \omega) \in W$ with $q \notin L$, since every basic
neighbourhood of such a point contains a preimage $\pi^{-1}(B)$.

Now fix $A \in \mathcal{B}_{S^1}$ and $k \in \mathbb{N}$, and put $r = \tfrac{1}{k + 1}$. Let
$M_{A, k}$ be the set of $p \in L$ for which $U(p, A, r)$ is contained in some member
$U_{p, A, k} \in \mathcal{U}$. For each $p \in L$, write
$$
S(p, A, r) = \Bigl\{q \in \mathbb{C} : 0 < |q - p| < r \text{ and } \frac{q - p}{|q - p|} \in A\Bigr\}
$$
for the corresponding open Euclidean sector in $\mathbb{C}$, and set
$G_{A, k} = \bigcup_{p \in M_{A, k}} S(p, A, r)$. Because $\mathbb{C}$ is second countable and
hence hereditarily Lindelöf (by
[second-countable spaces are hereditarily Lindelöf](../../theorems/second-countable-implies-hereditarily-lindelof.md)),
choose a countable subset $C_{A, k} \subseteq M_{A, k}$ such that
$\bigcup_{p \in C_{A, k}} S(p, A, r) = G_{A, k}$. If $p' \in M_{A, k}$ satisfies
$p' \in G_{A, k}$, then $p' \in S(p, A, r)$ for some $p \in C_{A, k}$, so every point
$(q, \omega) \in U(p', A, r)$ either has $q = p' \in S(p, A, r)$ or has
$q \in S(p', A, r) \subseteq G_{A, k}$; in either case $(q, \omega)$ lies in $U(p'', A, r)$ for
some $p'' \in C_{A, k}$.

Next we show that $E_{A, k} = M_{A, k} \setminus G_{A, k}$ is nowhere dense in $\mathbb{C}$.
Suppose to the contrary that $\overline{E_{A, k}}$ contains a nonempty open ball $B(c, \delta)$ in
$\mathbb{C}$. Pick $p \in E_{A, k} \cap B(c, \delta)$. Since $A$ is nonempty and $r > 0$, the open
set $S(p, A, r) \cap B(c, \delta)$ is nonempty, lies inside $G_{A, k}$, and is therefore disjoint
from $E_{A, k}$, contradicting $B(c, \delta) \subseteq \overline{E_{A, k}}$. Because
$E_{A, k} \subseteq L$ is nowhere dense in $\mathbb{C}$ and $L$ is a Luzin subset of the open disk
$D$, $E_{A, k}$ is countable.

Collecting the chosen sets $U_B$ together with $U_{p, A, k}$ for all
$(A, k) \in \mathcal{B}_{S^1} \times \mathbb{N}$ and all $p \in C_{A, k} \cup E_{A, k}$ gives a
countable subfamily of $\mathcal{U}$ covering $W$. Hence $F(L)$ is hereditarily Lindelöf and
therefore perfectly normal. $\blacksquare$
