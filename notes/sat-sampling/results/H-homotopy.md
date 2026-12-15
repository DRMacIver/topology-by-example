# Cluster H: homotopy/homology properties against general-topology properties

Conventions used throughout, from the property pages: singular homology; "acyclic" and
"rationally acyclic" include *nonempty and path connected*; "simply connected" includes nonempty;
"unique path class" is simple connectedness or empty; "finitely generated homology" means every
$H_n(X;\mathbb Z)$ f.g. and zero for large $n$. $S=\{0,1\}$ is the Sierpiński space with $\{1\}$
open (`sierpinski-space`).

Five underlying facts settle most of the cluster:

* **(A) Path components.** Rationally acyclic spaces are path connected (by definition), and
  f.g. $H_0$ means finitely many path components.
* **(B) Open-point wedge.** For any space $Y$ and closed point $y_0$, $Y\vee S$ (glue $0\in S$ to
  $y_0$) is homotopy equivalent to $Y$ and has an isolated point. So any homotopy profile can be
  combined with an isolated point once T₁ is dropped.
* **(C) Real functions on path-connected spaces.** Connected + basically disconnected, and path
  connected + F-space, each force every real function to be constant.
* **(D) Path fibres.** If the fibres of a nonconstant path are closed (T₁), $|X|\ge\mathrm{cov}(\mathcal M)$.
  If the coincidence relation of the path is closed (k₂-Hausdorff, US, weak Hausdorff),
  $|X|\ge\mathfrak c$.
* **(E) Standard complexes.** Wedges of $\mathbb{RP}^2$, acyclic complexes with infinite $\pi_1$,
  finite models of spheres, the Warsaw circle, and sums with a non-k-space.

---

## 1. rationally-acyclic + not-sigma-connected; rationally-acyclic + not-open-path-components — IMPOSSIBLE

**Theorem.** A rationally acyclic space is path connected.

*Proof.* By definition $\tilde H_0(X;\mathbb Q)=0$ and $X\neq\varnothing$. $H_0(X;\mathbb Q)$ is the
$\mathbb Q$-vector space on the path components, and $\tilde H_0=0$ means it has dimension 1. So
there is exactly one path component. $\blacksquare$

(The same proof gives *acyclic ⇒ path connected*. Only `rationally-acyclic-implies-connected` and
`acyclic-implies-connected` are recorded, which is the data gap.) The pairs then follow from the
recorded `path-connected-implies-sigma-connected` and `path-connected-implies-open-path-components`.
Minimal impossible sets: {path-connected, ¬sigma-connected} and {path-connected,
¬open-path-components}, already theorems; the new link is rationally-acyclic ⇒ path-connected.

## 2. rationally-acyclic + not-finitely-generated-homology — SPACE: $W_\infty=\bigvee_{n\in\mathbb N}\mathbb{RP}^2$

Take the CW wedge of countably many real projective planes at a 0-cell.
* Cellular homology of a CW wedge: $\tilde H_*(W_\infty)=\bigoplus_n \tilde H_*(\mathbb{RP}^2)$. So
  $H_1=\bigoplus_{\mathbb N}\mathbb Z/2$ (not finitely generated) and $H_n=0$ for $n\ge2$.
* With $\mathbb Q$ coefficients, $\tilde H_*(\mathbb{RP}^2;\mathbb Q)=0$, so $\tilde H_*(W_\infty;\mathbb Q)=0$.
  $W_\infty$ is path connected and nonempty, so it is **rationally acyclic**.
* **Not f.g. homology** ($H_1$), **not torsion-free** (nonzero 2-torsion in $H_1$), **H₁ nontrivial**.
* $\pi_1=\ast_{\mathbb N}\mathbb Z/2$ (van Kampen for CW wedges), which is infinite: $ab$ has infinite
  order in $\mathbb Z/2\ast\mathbb Z/2$. So it has **no finite fundamental group**, which also settles
  rationally-acyclic + not-finite-fundamental-group.
* **Not aspherical**: each $\mathbb{RP}^2$ is a retract of $W_\infty$ (collapse the other wedge
  summands), so $\pi_2(\mathbb{RP}^2)=\mathbb Z$ is a retract of $\pi_2(W_\infty)$.
* A CW complex is a k-space and Hausdorff, path connected and arc connected, of cardinality $\mathfrak c$.

## 3. rationally-acyclic + not-finite-fundamental-group; trivial-first-homology + not-finite-fundamental-group — SPACE: $K\vee K$, $K$ an acyclic 2-complex with $\pi_1$ the binary icosahedral group

Let $K$ be the presentation 2-complex of $\langle s,t\mid (st)^2s^{-3},\ s^3t^{-5}\rangle$, a
presentation of the binary icosahedral group $I^*$ of order 120. Equivalently, take the Poincaré
homology sphere minus an open 3-ball.
* The abelianised relation matrix is $\begin{pmatrix}-1&2\\3&-5\end{pmatrix}$, of determinant $-1$.
  So the cellular boundary $\partial_2:\mathbb Z^2\to\mathbb Z^2$ is an isomorphism, giving
  $H_1(K)=0=H_2(K)$. $K$ is **acyclic**.
* $X=K\vee K$ (CW wedge) has $\tilde H_*(X)=\tilde H_*(K)^2=0$, so it is **acyclic**. Hence it is
  rationally acyclic, has **trivial H₁**, has torsion-free and f.g. homology, and is
  path connected.
* $\pi_1(X)=I^*\ast I^*$ is infinite (free product of two nontrivial groups), so it has **no finite
  fundamental group**. In particular $X$ is not simply connected and not contractible.

This one space settles both pairs. It is stronger than needed: acyclic + infinite $\pi_1$.
`finite-presentation-22851dff` would also do if its open problem resolves the right way, but $K\vee K$
needs nothing open. Confidence high.

## 4. acyclic + not-weakly-locally-contractible — SPACE: `warsaw-circle`

Use the data's definition: $W=G\cup A$, with $G$ the graph of $\sin(1/x)$ on $(0,1]$ and
$A\supseteq L=\{0\}\times[-1,1]$. Put $T=W\setminus L$. $T$ is open in $W$ and homeomorphic to an
open interval. Its two ends are the "$G$-end" ($x\to0$ along $G$) and the "$A$-end" (approaching
$e=(0,-1)$ along $A$ from below). Both ends accumulate at $e$.

**$W$ is weakly contractible, hence acyclic.** A map $\phi:S^n\to W$ ($n\ge0$) has as image a
locally connected continuum $P$ (Hahn–Mazurkiewicz; continuous images of Peano continua in Hausdorff
spaces are Peano). $W$ is not locally connected, so $P\neq W$. If $P\supseteq T$ then
$P\supseteq\overline T=W$, so $P$ misses some $t\in T$. Then $W\setminus\{t\}$ has two path
components:
* the part of $T$ on the $G$-side of $t$, homeomorphic to an interval;
* $L$ together with the part of $A$ from $e$ to $t$, an arc.

Both are contractible. $\phi$ lands in one of them, so it is null-homotopic. Hence $\pi_n(W)=0$ for
all $n$ and $W$ is path connected. $W\to\mathrm{pt}$ is then a weak homotopy equivalence, which
induces isomorphisms on singular homology. So $W$ is **acyclic**, and also **aspherical**, simply
connected (recorded), rationally acyclic, with trivial $H_1$, torsion-free homology and f.g. homology.

**No point of $L$ has a contractible neighbourhood.** Let $p\in L$ and let $N$ be a neighbourhood
of $p$; suppose $N$ is contractible.
1. $N$ is path connected. Take $q\in G\cap N$ close to $p$, and a path $\gamma$ in $N$ from $q$ to
   $p$. Let $s$ be the first time $\gamma$ meets $L$. Then $\gamma([0,s))$ is an interval of
   $T\cong(0,1)$ containing $q$, with $\gamma(t)\to\gamma(s)\in L$.
2. That interval cannot run out through the $G$-end. If it did, then for $t\to s$ the point
   $\gamma(t)\in G$ would have $x$-coordinate $\to0$ continuously. By the intermediate value theorem
   it would sweep through every small $x$, so $\sin(1/x)$ would oscillate over $[-1,1]$ and
   $\gamma(t)$ could not converge.
3. So it runs out through the $A$-end, and $N$ contains the whole arc of $T$ from $q$ to the
   $A$-end. Points $q\in G$ arbitrarily near $L$ lie in $N$, so $N\supseteq T$ and $e\in N$.
4. The quotient $W\to W/L\cong S^1$ (the one-point compactification of $T$) restricts to
   $\pi:N\to S^1$. If $N$ is contractible, $\pi$ lifts to $g:N\to\mathbb R$. On $T\cong(0,1)$ the map
   $\pi$ is a standard once-around map, so $g=\tau+k$ there, where $\tau\in(0,1)$ is the coordinate
   on $T$ and $k\in\mathbb Z$.
5. Now $e$ is a limit of $G$-end points ($\sin(1/x)=-1$ infinitely often), so $g(e)=k$. It is also a
   limit of $A$-end points, so $g(e)=k+1$. Contradiction.

So $W$ is **not weakly locally contractible**, and in particular not contractible (which is already
recorded). Other easy values: not locally contractible; compact metric; cardinality $\mathfrak c$.
Confidence high.

## 5. not-acyclic + weakly-locally-contractible; not-contractible + weakly-locally-contractible — SPACE: `circle`

Every point of $S^1$ has a closed half-circle neighbourhood, an arc, which is contractible. So
$S^1$ is **weakly locally contractible** (the data has this as unknown). $H_1(S^1)=\mathbb Z$, so it
is **not acyclic** and **not contractible** (both recorded). Also locally contractible, and
semilocally simply connected. A two-point discrete space would also do. Confidence high.

## 6. not-aspherical + {not-finitely-generated-homology, not-k2-space, not-k3-space, not-arc-connected}; not-trivial-first-homology + {not-k2-space, not-open-path-components}; not-torsion-free-homology + {not-k3-space, not-finitely-generated-homology} — SPACE: $X_6=\mathbb{RP}^2\sqcup\mathcal A$, $\mathcal A$ = `arens-fort-space`

Disjoint sum (operator `sum`) of `real-projective-plane` and `arens-fort-space`.
* **Homology.** Singular chains split over summands. $\mathcal A$ is countable Hausdorff, hence
  totally path disconnected (recorded). So its singular complex is that of a discrete set:
  $H_0(\mathcal A)=\mathbb Z^{(\aleph_0)}$ and $H_n(\mathcal A)=0$ for $n\ge1$. Therefore
  $H_0(X_6)=\mathbb Z\oplus\mathbb Z^{(\aleph_0)}$, which is **not f.g.** Also
  $H_1(X_6)=\mathbb Z/2$, so **$H_1$ is nontrivial** and the homology is **not torsion-free**.
* **Not aspherical.** $\pi_2(\mathbb{RP}^2,x)=\mathbb Z$, since the universal cover is $S^2$.
* **Not k₂ and not k₃.** Both properties pass to closed subspaces.
  * k₂: let $A\subseteq F$ with $F$ closed and $A$ test-closed in $F$. For $g:K\to X$, the set
    $K'=g^{-1}(F)$ is compact Hausdorff and $g^{-1}(A)=(g|_{K'})^{-1}(A)$ is closed.
  * k₃: for compact Hausdorff $K\subseteq X$, the set $K\cap F$ is compact Hausdorff in $F$.

  $\mathcal A$ is a closed (clopen) summand, and it is neither k₂ nor k₃ (recorded).
* **Not arc connected**: it is disconnected.
* **No open path components.** The path components of $\mathcal A$ are singletons, and its special
  point is not isolated.
* Cardinality $\mathfrak c$, Hausdorff, not connected.

This covers eight of the listed pairs. Confidence high.

## 7. not-aspherical + not-cardinality-c (also + not-k3-space, + not-arc-connected) — SPACE: McCord's 6-point model $\mathbb S^2$

$\mathbb S^2=\mathbb S(\mathbb S(S^0))$ is the iterated non-Hausdorff suspension of the two-point
discrete space. It is the poset $\{a_0^\pm,a_1^\pm,a_2^\pm\}$ with $a_i^\pm<a_j^\pm$ for $i<j$, with
the topology whose open sets are the down-sets (equivalently, use up-sets; the two choices are
homeomorphic by order reversal). Its order complex is the boundary of the octahedron, $\cong S^2$.
* McCord's theorem gives a weak homotopy equivalence $S^2\to\mathbb S^2$. So $\pi_2(\mathbb S^2)=\mathbb Z$:
  **not aspherical**. It is simply connected, $H_*\cong H_*(S^2)$ (f.g., torsion-free, not
  acyclic), and path connected.
* $|\mathbb S^2|=6\neq\mathfrak c$: **cardinality not $\mathfrak c$**, and less than $\mathfrak c$.
* **Not k₃.** In a finite space every Hausdorff subspace is discrete. So every subset passes the k₃
  test, and a finite k₃ space is discrete; $\mathbb S^2$ is not discrete.
* k₂ (finite ⇒ first countable ⇒ sequential ⇒ k₂).
* **Not arc connected**: an injective path would need uncountably many points.
* Has an isolated point (a minimal point of the poset), and is T₀ but not T₁.

An alternative for not-cardinality-c alone is $S^2\sqcup D$ with $D$ discrete of size $2^{\mathfrak c}$.
Confidence high.

## 8. finitely-generated-homology + not-open-components; not-connected-quasicomponents + finitely-generated-homology — IMPOSSIBLE

**Theorem.** If $H_0(X;\mathbb Z)$ is finitely generated, then $X$ has finitely many path
components, hence finitely many components. Every component is then clopen, and every
quasicomponent equals its component.

*Proof.* $H_0$ is free abelian on the set of path components, so that set is finite. Each component
is a union of path components, so there are finitely many components. Components are closed, so
each component's complement is a finite union of closed sets and is closed: components are clopen,
so **open components**. The quasicomponent $Q_x$ lies in every clopen set containing $x$, in
particular in the component $C_x$, and always $C_x\subseteq Q_x$. So $Q_x=C_x$ is connected:
**connected quasicomponents**. $\blacksquare$

Only finite generation of $H_0$ is used. Minimal impossible sets: {finitely-generated-homology,
¬open-components} and {finitely-generated-homology, ¬connected-quasicomponents}.

## 9. finitely-generated-homology + not-open-path-components — SPACE: `closed-topologists-sine-curve`

$X=G\cup L$, with $G$ the graph of $\sin(1/x)$ on $(0,1]$ and $L=\{0\}\times[-1,1]$. Its path
components are $G\cong(0,1]$ and $L\cong[-1,1]$, both contractible. Singular homology is the direct
sum over path components, so $H_0=\mathbb Z^2$ and $H_n=0$ for $n\ge1$: **f.g. homology**, also
torsion-free with trivial $H_1$. Every neighbourhood of a point of $L$ meets $G$, so $L$ is not open:
**no open path components**. Its components are open (it is connected). This agrees with §8:
finitely many path components does not force them to be open. The open `topologists-sine-curve`
works the same way. Confidence high.

## 10. strongly-locally-homogeneous + not-finitely-many-orbits — SPACE: $\bigsqcup_{n\ge1}\mathbb R^n$

* **Strongly locally homogeneous.** Open balls inside a summand form a base. For $x,y$ in an open
  ball $B$, there is a homeomorphism of the closed ball that fixes the boundary sphere and sends $x$
  to $y$ (radial push). Extend it by the identity.
* **Infinitely many orbits.** A homeomorphism carrying $x\in\mathbb R^n$ to $y\in\mathbb R^m$
  restricts to a homeomorphism between open subsets of $\mathbb R^n$ and $\mathbb R^m$. Invariance of
  domain gives $n=m$, so the summands lie in distinct orbits.
* Also metrizable, locally compact, separable, not connected, homeomorphism orbits open.

The recorded `open-orbits-infinitely-many-non-compact-open-space` is not usable here as it stands,
because its box-power summand is not obviously strongly locally homogeneous. Without that summand,
$\bigsqcup_n\mathbb R^{I_{n+2}}$ would also work, distinguishing orbits by cardinality alone (no
invariance of domain needed). Confidence high.

## 11. not-pseudocompact + simply-connected + basically-disconnected — IMPOSSIBLE

**Theorem.** A connected, basically disconnected space is strongly connected (every real function is
constant), hence pseudocompact.

*Proof.* Suppose $f:X\to\mathbb R$ is continuous and nonconstant, and pick $a$ strictly between two
of its values. $U=\{f>a\}=\mathrm{coz}(\max(f-a,0))$ is a nonempty cozero set. Its closure is open
by hypothesis and closed, and $X$ is connected, so $\overline U=X$. But $\overline U\subseteq\{f\ge a\}$,
contradicting the value below $a$. $\blacksquare$

Minimal impossible set: {connected, basically-disconnected, ¬strongly-connected}. The triple follows
via simply connected ⇒ connected and strongly connected ⇒ pseudocompact.

## 12. not-pseudocompact + simply-connected + f-space — IMPOSSIBLE

**Theorem.** In an F-space every continuous $f:X\to\mathbb R$ is constant on each path component. So a
path-connected F-space is strongly connected, hence pseudocompact.

*Proof.* Let $\gamma$ be a path with $s=f\circ\gamma$ nonconstant, say $s(0)<a<b<s(1)$. Let
$t_1=\inf\{s\ge b\}$ and $t^*=\sup\{t<t_1:s(t)\le a\}$. Then $s(t^*)=a$ and $s>a$ on $(t^*,t_1]$, so
for every $\varepsilon>0$, $s([t^*,t^*+\varepsilon])\supseteq[a,a+\delta]$ for some $\delta>0$.

Take $c_n\downarrow a$ and set
$U=f^{-1}\big(\bigcup_n(c_{2n+1},c_{2n})\big)$ and $V=f^{-1}\big(\bigcup_n(c_{2n+2},c_{2n+1})\big)$.
These are disjoint cozero sets, since a preimage of an open subset of $\mathbb R$ is a cozero set
(compose $f$ with the distance to the complement). Every right neighbourhood of $t^*$ meets both
$\gamma^{-1}(U)$ and $\gamma^{-1}(V)$, so $\gamma(t^*)\in\overline U\cap\overline V$. This contradicts
the F-space property. $\blacksquare$

Minimal impossible set: {path-connected, f-space, ¬strongly-connected}. "Connected" does not
suffice: $\beta[0,\infty)\setminus[0,\infty)$ is a connected compact F-space with nonconstant real
functions. Basically disconnected ⇒ F-space also holds with these definitions: if $U,V$ are disjoint
cozero sets and $\overline U$ is open, then $V\cap\overline U=\varnothing$, so
$\overline V\cap\overline U=\varnothing$. Confidence high.

## 13. not-pseudocompact + simply-connected + compact-open-basis — SPACE: the arrow-point real line $\mathbb R^\pm$

Points: the reals $x\in\mathbb R$ and two extra points $c^+,c^-$ for each $c\in\mathbb R$. Write
$E(I)=I\cup\{d^\pm:d\in I\}$. Neighbourhood bases:
* real $x$: $E((x-\delta,x+\delta))$;
* $c^+$: $\{c^+\}\cup E((c,c+\varepsilon))$;
* $c^-$: $\{c^-\}\cup E((c-\varepsilon,c))$.

Each basic set contains a basic neighbourhood of each of its points, so this is a topology.

* **Compact open basis.** For $a<b$ let $K_{a,b}=\{a^+\}\cup E((a,b))\cup\{b^-\}$. It is open.
  It is compact: in any open cover, the members containing $a^+$ and $b^-$ cover
  $E((a,a+\varepsilon))$ and $E((b-\varepsilon,b))$, and finitely many members cover
  $E([a+\varepsilon,b-\varepsilon])$ by compactness of $[a+\varepsilon,b-\varepsilon]$ (a member
  containing a real $x$ contains $E$ of an interval around $x$). For a real $x$ in an open $W$, some
  $K_{a,b}\ni x$ lies in $W$; for $c^+$ use $K_{c,c+\varepsilon}$, and for $c^-$ use $K_{c-\varepsilon,c}$.
* **Contractible.** The retraction $\rho(x)=x$, $\rho(c^\pm)=c$ onto $\mathbb R$ is continuous, and
  $\mathbb R$ sits inside as a subspace with its usual topology. Every neighbourhood of $\rho(z)$
  contains $z$. Define $H(z,s)=z$ for $s<1$ and $H(z,1)=\rho(z)$. To check $H$ is continuous at a
  point $(z,1)$ with $\rho(z)\in V$, use the neighbourhood $(V\cap\rho^{-1}(V))\times[0,1]$; at
  $(z,s<1)$ use $V\times[0,1)$. So $\mathrm{id}\simeq\rho$, and the space is homotopy equivalent to
  $\mathbb R$: contractible, hence **simply connected**.
* **Not pseudocompact**: $\rho$ is an unbounded continuous real function.
* Also T₀, not T₁ ($x\in\overline{\{x^+\}}$), path connected, not strongly connected, no isolated
  point, cardinality $\mathfrak c$.

This is an elementary version of an open subspace of $\mathrm{Spec}\,C(\mathbb R)$, which works the
same way. Confidence high.

## 14. Open-point wedges $Y\vee S$ (fact B)

**Lemma.** Let $y_0\in Y$ be closed and $X=Y\vee S$, i.e. $Y\cup\{p\}$ where $V$ is open iff $V\cap Y$
is open and ($y_0\in V\Rightarrow p\in V$). This is the `wedge` operator with the Sierpiński space
glued at its closed point. Then:
1. $p$ is isolated;
2. $X\simeq Y$;
3. no point of $X$ is joined to $p$ by an injective path, so $X$ is not arc connected;
4. if $Y$ is not Baire, neither is $X$.

*Proof.*
1. $\{p\}$ is open.
2. $r:X\to Y$ with $r(p)=y_0$ is continuous. $H(x,s)=x$ on $Y$, with $H(p,s)=p$ for $s<1$ and
   $H(p,1)=y_0$, is continuous: if $p\in V$ and $y_0\in V$, the preimage of $V$ is
   $(V\cap Y\cup\{p\})\times I$; if $p\in V$ and $y_0\notin V$, it is $(V\cap Y)\times I\cup\{p\}\times[0,1)$;
   if $p\notin V$, it is $(V\cap Y)\times I$. All are open. So $\mathrm{id}_X\simeq i\circ r$, while
   $r\circ i=\mathrm{id}_Y$.
3. The preimage of $\{p\}$ under a path is a nonempty open subset of $[0,1]$.
4. $Y$ is closed in $X$, and $p\notin\overline N$ for $N\subseteq Y$. So a set nowhere dense in $Y$
   is nowhere dense in $X$, and the nonempty open set $Y\setminus\{y_0\}$ is meagre in $X$. $\blacksquare$

Instances:
* **`real-line` ∨ S**: has an isolated point, contractible (so simply connected), **not
  pseudocompact** ($r$ composed with the identity is unbounded), **not arc connected**, **not strongly
  connected**. This settles not-pseudocompact + simply-connected + has-isolated-point, ... +
  not-arc-connected, and has-isolated-point + simply-connected + not-strongly-connected.
* **`sphere` ∨ S**: has an isolated point, simply connected, **not acyclic**, **not contractible**
  ($\simeq S^2$), not aspherical, compact, not arc connected. This settles has-isolated-point +
  simply-connected + not-acyclic and ... + not-contractible.
* **`real-direct-sum` ∨ S**: has an isolated point, contractible, **not Baire** (part 4 of the lemma;
  $\mathbb R^\infty$ is the union of the nowhere dense $\mathbb R^n$), not pseudocompact. This settles
  has-isolated-point + simply-connected + not-baire.

None of these is T₁, as they cannot be: `connected-t1-has-isolated-point-implies-subsingleton` is
recorded. Confidence high.

## 15. not-acyclic + not-pseudonormal + simply-connected — SPACE: `sphere` × `particular-point-finite`

Let $P=\{p,a,b\}$ have the particular point topology; it is contractible (recorded).
$S^2\times P\simeq S^2$, so it is **simply connected** and **not acyclic** ($H_2=\mathbb Z$). It is
**not pseudonormal**: $\{s\}\times P\cong P$ is closed, pseudonormality passes to closed subspaces,
and $P$ is not pseudonormal (the points $a$ and $b$ are closed and cannot be separated). Also compact,
not aspherical, not T₁, cardinality $\mathfrak c$. Confidence high.

## 16. not-dim-at-most-one + weakly-infinite-dimensional + {not-paracompact, not-metacompact, not-sequential, not-perfectly-normal}; not-dim-at-most-one + finite-dimensional + not-metacompact — SPACE: `closed-square` ⊔ `carvalho-rodrigues-dowker-p-space`

Let $Z$ be the recorded Carvalho–Rodrigues Dowker P-space. The data has it as weakly
infinite-dimensional, dim ≤ 1, finite-dimensional, not metacompact (so not paracompact), not
sequential, and not perfectly normal. Let $X=[0,1]^2\sqcup Z$.
* **dim.** $\dim X=\max(\dim[0,1]^2,\dim Z)=2$.
  * ≤: shrink a finite open cover on each summand separately and take unions.
  * ≥: dim is monotone on closed subspaces with this definition. Given a finite cover $(W_i\cap F)$ of
    a closed $F$, shrink the cover $(W_i)\cup\{X\setminus F\}$ of $X$ and intersect with $F$.

  So X is **not dim ≤ 1** and **finite-dimensional**.
* **WID.** Take partitions in each summand for the restricted pairs and take unions; then
  $\bigcap_n L_n=\bigcap_n L_n^{\square}\cup\bigcap_n L_n^{Z}=\varnothing$. Here $[0,1]^2$ is WID
  (recorded).
* **Not metacompact, not paracompact, not sequential, not perfectly normal**: each passes to the
  clopen summand $Z$.

This one space settles all five combinations, using only recorded values of the two summands.
Confidence high, given the recorded values of $Z$.

## 17. not-dim-at-most-one + weakly-infinite-dimensional + zero-dimensional — OPEN (expected space)

What I can prove:
* A *normal* space with $\dim\le n$ is WID. By the theorem on partitions for normal spaces
  (Engelking, *Theory of Dimensions*, §3.2), any $n+1$ pairs have partitions with empty
  intersection; other pairs get arbitrary partitions, which exist in normal spaces.
* So any normal space with a clopen base and $2\le\dim<\infty$ realises the triple. I recall
  constructions of metrizable spaces with ind 0 and dim $n$ for every $n$ (in the line of Roy's space,
  which has ind 0 and dim 1; I believe by Kulesza or Mrówka), but I could not verify a reference.
  Roy's space alone gives only dim 1.
* Non-normal attempts fail. Ψ-spaces with $\beta\Psi\setminus\Psi\cong[0,1]^2$ (Terasawa-type) have
  dim ≥ 2, but a Luzin pair of closed subsets of the almost disjoint family has no partition at all,
  so they are not WID. Hyperconnected and ultraconnected tricks give dim 0 or no partitions.
  Zero-dimensional forces the T₀ quotient to be Tychonoff, so non-T₁ tricks are unavailable.

Verdict: open; expected space (a normal ind-0 space with finite dim ≥ 2). Confidence low.

## 18. cardinality-less-than-c + not-totally-path-disconnected + {k2-hausdorff, unique-sequential-limits, weak-hausdorff} — IMPOSSIBLE (ZFC)

**Theorem.** If $X$ is k₂-Hausdorff, or US, or weak Hausdorff, and $X$ has a nonconstant path, then
$|X|\ge\mathfrak c$.

*Proof.* Let $\gamma:[0,1]\to X$ be nonconstant and $R=\{(s,t):\gamma(s)=\gamma(t)\}$.
* k₂-Hausdorff: $R$ is the coincidence set of $\gamma\pi_1,\gamma\pi_2:[0,1]^2\to X$, so it is closed.
* US: if $(s_n,t_n)\to(s,t)$ in $R$, the sequence $\gamma(s_n)=\gamma(t_n)$ converges to $\gamma(s)$
  and to $\gamma(t)$, so $\gamma(s)=\gamma(t)$. $R$ is sequentially closed, hence closed.

In both cases $[0,1]/R$ is a compact Hausdorff space (closed equivalence relation on a compact
Hausdorff space), connected, with at least two points. It injects continuously into $X$.

* Weak Hausdorff: $Y=\gamma([0,1])$ is closed and Hausdorff. Points are closed, being images of a
  point. For $y_1\neq y_2$ in $Y$, separate the disjoint compact fibres by disjoint open
  $U_1,U_2\subseteq[0,1]$. Then $Y\setminus\gamma([0,1]\setminus U_i)$ are disjoint relatively open
  neighbourhoods of $y_i$.

In each case $X$ contains the image of a connected compact Hausdorff space with ≥ 2 points, and
such a space maps onto $[0,1]$ by Urysohn's lemma. So $|X|\ge\mathfrak c$. $\blacksquare$

Minimal impossible sets: {k2-hausdorff, ¬totally-path-disconnected, cardinality-less-than-c}, and
likewise for unique-sequential-limits and for weak-hausdorff. Confidence high.

## 19. cardinality-less-than-c + not-totally-path-disconnected + t1 — INDEPENDENT

**ZFC theorem.** A T₁ space with a nonconstant path has $|X|\ge\mathrm{cov}(\mathcal M)$. In particular
this is impossible under CH or MA, and impossible for countable $X$.

*Proof.* The fibres of $\gamma$ partition $[0,1]$ into $\kappa\le|X|$ nonempty closed sets, with
$\kappa\ge2$. Let $D=[0,1]\setminus\bigcup_K\operatorname{int}K$. $D$ is closed, and nonempty by
connectedness.

Claim: no $K\cap D$ contains a nonempty relatively open $J\cap D$, with $J$ an open interval.
Suppose one did. Each component of $J\setminus K$ misses $D$, so it lies in $\bigcup\operatorname{int}K'$
and, being connected, in a single $\operatorname{int}K'$. An endpoint of it inside $J$ would lie in
both $K$ and $\overline{K'}=K'$, which is impossible. So $J\subseteq K$, hence $J\subseteq\operatorname{int}K$
and $J\cap D=\varnothing$, a contradiction.

So $D$ is perfect (an isolated point of $D$ would violate the claim) and compact. It is covered by
$\kappa$ closed sets $K\cap D$, each nowhere dense in $D$. Hence $\kappa\ge\mathrm{cov}(\mathcal M)$. $\blacksquare$

**Consistency of a space.** J. Stern, *Partitions of the real line into ℵ₁ closed sets* (LNM 669,
1978), is cited from memory and should be checked. It shows that $\mathbb R$ can be partitioned into
$\aleph_1$ closed sets with $\mathfrak c>\aleph_1$. Pick an $[a,b]$ that meets two pieces; its traces
give a partition $P$ of $[a,b]\cong[0,1]$ into $\aleph_1<\mathfrak c$ closed sets with at least two
pieces. The quotient $[0,1]/P$ is T₁ (the fibres are closed), has size $\aleph_1<\mathfrak c$, and the
quotient map is a nonconstant path. So the triple holds there.

So in ZFC the triple is equivalent to "some partition of $[0,1]$ into between 2 and fewer than
$\mathfrak c$ closed sets", which is independent. Confidence medium; the consistency half rests on
the recalled Stern result.

## 20. cardinality-less-than-c + not-totally-path-disconnected + gdelta-points — impossible under cov(M)=c; ZFC status OPEN

G_δ points imply T₁ (each singleton is an intersection of open sets), so §19 gives impossibility
under $\mathrm{cov}(\mathcal M)=\mathfrak c$ (CH, MA) and for countable $X$.

For consistency one needs a partition $P$ of $[0,1]$ into fewer than $\mathfrak c$ closed sets such
that the complement of each piece is a countable union of closed $P$-saturated sets. Passing to the
image of the path with the quotient topology is harmless, since that topology is finer than the
subspace topology and so preserves G_δ points. I did not determine whether Stern-type partitions can
be chosen with this property. Confidence low.

---

```json
[
 {"literals": {"rationally-acyclic": true, "path-connected": false}, "verdict": "impossible", "statement": "Rationally acyclic (and acyclic) spaces are path connected; with the recorded path-connected => sigma-connected and => open path components this kills rationally-acyclic + not-sigma-connected and + not-open-path-components.", "confidence": "high"},
 {"literals": {"rationally-acyclic": true, "acyclic": false, "finitely-generated-homology": false, "finite-fundamental-group": false, "aspherical": false, "torsion-free-homology": false, "trivial-first-homology": false, "path-connected": true, "arc-connected": true, "simply-connected": false, "k2-space": true, "cardinality-c": true}, "verdict": "space", "statement": "Countable CW wedge of real projective planes", "confidence": "high"},
 {"literals": {"acyclic": true, "rationally-acyclic": true, "trivial-first-homology": true, "finite-fundamental-group": false, "finitely-generated-homology": true, "torsion-free-homology": true, "simply-connected": false, "contractible": false, "path-connected": true}, "verdict": "space", "statement": "Wedge of two copies of the acyclic presentation 2-complex of the binary icosahedral group (punctured Poincare sphere)", "confidence": "high"},
 {"literals": {"acyclic": true, "rationally-acyclic": true, "weakly-locally-contractible": false, "contractible": false, "aspherical": true, "simply-connected": true, "trivial-first-homology": true, "torsion-free-homology": true, "finitely-generated-homology": true}, "verdict": "space", "statement": "warsaw-circle: weakly contractible (hence acyclic, aspherical) and no point of the limit segment has a contractible neighbourhood", "confidence": "high"},
 {"literals": {"weakly-locally-contractible": true, "acyclic": false, "contractible": false, "rationally-acyclic": false}, "verdict": "space", "statement": "circle (each point has an arc neighbourhood)", "confidence": "high"},
 {"literals": {"aspherical": false, "finitely-generated-homology": false, "k2-space": false, "k3-space": false, "arc-connected": false, "path-connected": false, "trivial-first-homology": false, "torsion-free-homology": false, "open-path-components": false, "cardinality-c": true}, "verdict": "space", "statement": "Disjoint sum real-projective-plane + arens-fort-space", "confidence": "high"},
 {"literals": {"aspherical": false, "cardinality-c": false, "cardinality-less-than-c": true, "k3-space": false, "k2-space": true, "arc-connected": false, "path-connected": true, "simply-connected": true, "acyclic": false, "finitely-generated-homology": true, "torsion-free-homology": true, "has-isolated-point": true, "t1": false}, "verdict": "space", "statement": "McCord's 6-point finite model of the 2-sphere (iterated non-Hausdorff suspension of S^0)", "confidence": "high"},
 {"literals": {"finitely-generated-homology": true, "open-components": false}, "verdict": "impossible", "statement": "Finitely generated H_0 gives finitely many path components, hence finitely many (clopen) components: open components.", "confidence": "high"},
 {"literals": {"finitely-generated-homology": true, "connected-quasicomponents": false}, "verdict": "impossible", "statement": "Finitely many components are clopen, so quasicomponents equal components.", "confidence": "high"},
 {"literals": {"finitely-generated-homology": true, "open-path-components": false, "torsion-free-homology": true, "trivial-first-homology": true, "path-connected": false}, "verdict": "space", "statement": "closed-topologists-sine-curve (H_0 = Z^2, higher homology zero, limit segment a non-open path component)", "confidence": "high"},
 {"literals": {"strongly-locally-homogeneous": true, "finitely-many-orbits": false}, "verdict": "space", "statement": "Disjoint sum of R^n over n >= 1 (orbits separated by invariance of domain)", "confidence": "high"},
 {"literals": {"connected": true, "basically-disconnected": true, "strongly-connected": false}, "verdict": "impossible", "statement": "A connected basically disconnected space is strongly connected (hence pseudocompact).", "confidence": "high"},
 {"literals": {"path-connected": true, "f-space": true, "strongly-connected": false}, "verdict": "impossible", "statement": "In an F-space every real function is constant on path components; so a path-connected F-space is strongly connected (hence pseudocompact).", "confidence": "high"},
 {"literals": {"compact-open-basis": true, "pseudocompact": false, "simply-connected": true, "contractible": true, "path-connected": true, "t0": true, "t1": false, "has-isolated-point": false, "strongly-connected": false}, "verdict": "space", "statement": "Arrow-point real line: R plus points c^+, c^- with one-sided neighbourhoods; retracts by a homotopy onto R", "confidence": "high"},
 {"literals": {"has-isolated-point": true, "simply-connected": true, "contractible": true, "pseudocompact": false, "arc-connected": false, "strongly-connected": false, "t1": false}, "verdict": "space", "statement": "real-line wedge sierpinski-space (open point glued to a point of R)", "confidence": "high"},
 {"literals": {"has-isolated-point": true, "simply-connected": true, "acyclic": false, "contractible": false, "aspherical": false, "arc-connected": false, "compact": true}, "verdict": "space", "statement": "sphere wedge sierpinski-space", "confidence": "high"},
 {"literals": {"has-isolated-point": true, "simply-connected": true, "contractible": true, "baire": false, "pseudocompact": false, "arc-connected": false}, "verdict": "space", "statement": "real-direct-sum wedge sierpinski-space", "confidence": "high"},
 {"literals": {"simply-connected": true, "acyclic": false, "pseudonormal": false, "contractible": false, "aspherical": false, "compact": true}, "verdict": "space", "statement": "sphere x particular-point-finite", "confidence": "high"},
 {"literals": {"dim-at-most-one": false, "finite-dimensional": true, "weakly-infinite-dimensional": true, "metacompact": false, "paracompact": false, "sequential": false, "perfectly-normal": false}, "verdict": "space", "statement": "Disjoint sum closed-square + carvalho-rodrigues-dowker-p-space", "confidence": "high"},
 {"literals": {"dim-at-most-one": false, "weakly-infinite-dimensional": true, "zero-dimensional": true}, "verdict": "open", "statement": "Expected: a normal space with ind 0 and 2 <= dim < infinity (normal finite-dimensional spaces are WID); no verified reference found", "confidence": "low"},
 {"literals": {"k2-hausdorff": true, "totally-path-disconnected": false, "cardinality-less-than-c": true}, "verdict": "impossible", "statement": "A k2-Hausdorff space with a nonconstant path contains a continuous injective image of a nondegenerate Peano continuum, so has at least c points.", "confidence": "high"},
 {"literals": {"unique-sequential-limits": true, "totally-path-disconnected": false, "cardinality-less-than-c": true}, "verdict": "impossible", "statement": "In a US space the coincidence relation of a path is closed, so a nonconstant path forces at least c points.", "confidence": "high"},
 {"literals": {"weak-hausdorff": true, "totally-path-disconnected": false, "cardinality-less-than-c": true}, "verdict": "impossible", "statement": "In a weak Hausdorff space path images are compact Hausdorff, so a nonconstant path forces at least c points.", "confidence": "high"},
 {"literals": {"t1": true, "totally-path-disconnected": false, "cardinality-less-than-c": true}, "verdict": "independent", "statement": "ZFC: |X| >= cov(M) (impossible under CH/MA); consistent via a quotient of [0,1] by Stern's partition into aleph_1 closed sets with c > aleph_1", "confidence": "medium"},
 {"literals": {"gdelta-points": true, "totally-path-disconnected": false, "cardinality-less-than-c": true}, "verdict": "open", "statement": "Impossible under cov(M) = c (G_delta points imply T1); ZFC status undetermined", "confidence": "low"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
