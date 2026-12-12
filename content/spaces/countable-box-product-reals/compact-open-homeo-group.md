---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_compactOpenHomeoGroup
---
Identify two sequences if they agree eventually, and let $q$ be the quotient
map. We first show that a compact set $K$ meets only finitely many classes.

For any sequence $a$ and any positive weights $w_n$, the set
$$
B(a,w)=\{x : \sup_n w_n |x_n-a_n| < \infty\}
$$
is saturated and clopen. Indeed, changing finitely many coordinates preserves
membership, as does perturbing each coordinate by less than $1/w_n$.
Given countably many classes different from $q(a)$, choose a representative
of each. For every representative $b$ and every positive integer $m$, choose
a fresh index $n$ with $a_n\ne b_n$ and put $w_n=m/|a_n-b_n|$. This is
possible by enumerating the pairs and making the choices successively.
Set the remaining weights to one. The image of $B(a,w)$ is a clopen
neighbourhood of $q(a)$ avoiding every listed class. Thus every countable
subset of the quotient is closed and discrete. An infinite compact image
$q(K)$ would contain a countably infinite closed discrete subspace, which
is impossible.

Now let $N$ be any basic compact-open neighbourhood of the identity, and
let $K$ be the union of the finitely many compact sets in its tests. All
translations by vectors in some open box about zero belong to $N$, by
continuity of addition and compactness of each test set. Pick a vector $y$
in this box whose coordinates differ at every index from those of a fixed
finite list of representatives of $q(K)$. Then $q(y)\notin q(K)$.
Choose a saturated clopen neighbourhood of $y$ missing $K$ as above.

On that neighbourhood add $2-y_0$ to the zeroth coordinate and leave
all other coordinates unchanged. Off the neighbourhood take the identity.
The neighbourhood is invariant under this translation, so the resulting map
is a homeomorphism. It fixes $K$ pointwise and therefore belongs to $N$.
Its composite with translation by $y$ takes zero to a sequence with zeroth
coordinate $2$. Thus no such $N$ has all its pairwise composites in the
identity neighbourhood defined by sending zero into $\{x:x_0<1\}$.
Composition is discontinuous. $\blacksquare$
