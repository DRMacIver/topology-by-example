---
name: Two γ-spaces whose sum fails the γ-property under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.GammaPair.exists_pair_subspaces
concerns:
  spaces: [cantor-set]
  operators: [sum]
references:
  - source: miller-tsaban-zdomskyy-products
    locator: Theorem 3.2, Definition 3.3 and the proof of Theorem 4.2
    note: The free-coordinate construction is adapted here to open covers.
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There are subspaces
$X_0,X_1$ of [Cantor space](../spaces/cantor-set/index.md) $2^{\mathbb N}$
which both satisfy [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md)
while their [disjoint sum](../operators/sum.md) does not.

## Proof

We construct the two spaces together. At each stage we add a pair of
binary sequences and all their finite modifications. We want the two
sequences to differ infinitely often, but to agree on long intervals
that prevent [uniform separation](gamma-uniform-separation.md).

### Partial sequences

A pattern $p$ prescribes a bit at every coordinate outside an infinite
set of free coordinates. Its endpoint $p_b$, for $b=0,1$, fills all
free coordinates with $b$. Let $Q_b(p)$ consist of all finite
modifications of $p_b$, including $p_b$ itself. A pattern $q$ refines
$p$ if it keeps all but finitely many of the prescriptions of $p$.
Thus a finite modification of either endpoint of $q$ obeys all but
finitely many prescriptions of $p$.

Every countable chain under refinement has a common refinement.
Exhaust the chain by increasing finite subfamilies $E_i$. Each
nonempty $E_i$ has a member refining all the others. Hence there are
arbitrarily large coordinates free in every member of $E_i$, and
sufficiently far out the prescriptions within $E_i$ never conflict.
Choose strictly increasing $a_i$, each free throughout $E_i$ and
beyond all its conflicts. Keep the $a_i$ free. Between $a_i$ and
$a_{i+1}$ follow all prescriptions of $E_i$. Fill the remaining
places arbitrarily. This refines every member of the chain.

### Open covers

Fix a countable basis of Cantor space. Write $\mathcal B$ for all
finite unions of its members. To establish the $\gamma$-property of a
subspace $X$, it suffices to consider families $\mathcal U\subseteq
\mathcal B$ in which some member contains each given finite subset of
$X$. We seek a sequence from $\mathcal U$ to which each point of $X$
belongs eventually.

Indeed, given an open [$\omega$-cover](gamma-and-omega-covers.md)
of $X$, take all members of $\mathcal B$ whose traces on $X$ are
contained in a cover member. For each finite subset, take a cover
member containing it and, inside an ambient open set representing
that member, a basic neighbourhood of each of the finitely many points.
Their union belongs to the family. A sequence as above gives a
sequence of containing cover members. Its range is a $\gamma$-cover,
since no proper subset can occur infinitely often. Now use the
[single-cover criterion](gamma-cover-diagonal-selection.md).

### The construction

By CH, list along $\omega_1$ all triples
$(b,\mathcal U,f)$ with $b\in\{0,1\}$, $\mathcal U\subseteq\mathcal B$
and $f\colon\mathbb N\to\mathbb N$. At each stage we choose a pattern
$q$ refining all earlier patterns and add $Q_0(q)$ to $X_0$ and
$Q_1(q)$ to $X_1$.

At the stage for $(b,\mathcal U,f)$ take a common refinement $p$ of
the countably many earlier patterns. Let $D$ be the countable set
already added to $X_b$. We will keep $q_b=p_b$. Consequently, if
some finite subset of $D\cup Q_b(p)$ lies in no member of $\mathcal U$,
this will remain the case. In that event we need only arrange the
intervals of agreement below, taking $m(k)=k$.

Otherwise exhaust $D$ by increasing finite sets $D_k$. Choose
$U_k\in\mathcal U$ containing $D_k$ and every sequence agreeing with
$p_b$ from coordinate $k$ onwards. There are only $2^k$ such sequences.
For each one, some initial segment determines a neighbourhood in
$U_k$. Take $m(k)\ge k$ bounding their lengths. Any sequence agreeing
with $p_b$ on $[k,m(k))$ belongs to $U_k$, since it has the same first
$m(k)$ bits as one of those $2^k$ sequences.

Starting with $k_0=0$, take a free coordinate $a_i$ of $p$ at least
$\max\{k_i,m(k_i),f(k_i)\}$ and put $k_{i+1}=a_i+1$. Keep precisely
the $a_i$ free in $q$, using $p_b$ everywhere else. Then $q$ refines
$p$ and $q_b=p_b$. Its two endpoints agree on $[k_i,f(k_i))$ for
every $i$.

### Verification

For an actual covering family $\mathcal U$ of the required kind on
the final $X_b$, the selection step at its stage must have succeeded.
Each earlier point belongs eventually to $U_{k_i}$ by the exhaustion
of $D$. Each point added at that stage or later obeys all sufficiently
late prescriptions of $q$, hence agrees with $p_b$ on $[k_i,m(k_i))$
for all sufficiently large $i$. Thus it too belongs eventually to
$U_{k_i}$. This proves the $\gamma$-property for both spaces.

Every pair of points from opposite sides differs infinitely often.
Indeed, all but finitely many free coordinates of the later pattern
are also free in the earlier one, and the two endpoints use opposite
bits there. Finite modifications preserve this conclusion. But every
proposed uniform bound $f$ is defeated by the two endpoints added at
its stage, which agree on $[k_i,f(k_i))$ for every $i$. The
[uniform separation theorem](gamma-uniform-separation.md) therefore
rules out the $\gamma$-property of the sum. $\blacksquare$
