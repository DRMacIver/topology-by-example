# Round 2, cluster N: tightness, networks, local countability, homotopy leftovers

Conventions from the property pages: a *$G_\delta$ space* (`gdelta-space`) is one in which every
closed set is a countable intersection of open sets (this property is hereditary: traces of the
open sets work in a subspace); *anticompact* means every compact subset is finite; *has a
nontrivial convergent sequence* means some injective sequence converges. No separation axiom is
assumed unless stated.

---

## N1. not-countable-tightness + gdelta-space + third

### N1a. Thirds countable-pi-weight, not-k1-hausdorff, not-k2-hausdorff, not-kc-space, not-countable-dense-homogeneous — SPACE: the countable dense extension $X(Z)$ of `bing-example-h`

**Construction.** Let $Z$ be any space with at least two points, and $D=\{d_0,d_1,\dots\}$ a
countably infinite set disjoint from $Z$. On $X(Z)=Z\cup D$ declare open the sets $V\cup E$ with
$V$ open in $Z$, $E\subseteq D$, and $D\setminus E$ finite whenever $V\neq\varnothing$. These sets
contain $\varnothing$ and $X(Z)$ and are closed under unions (if some $V_i\ne\varnothing$ its $E_i$ is
already cofinite) and finite intersections. Take $Z=$ `bing-example-h` (recorded: perfectly normal,
hence a $G_\delta$ space, and not countably tight).

* *Each $d\in D$ is isolated* ($V=\varnothing$, $E=\{d\}$), and *no $z\in Z$ is isolated* (every
  open set containing $z$ contains a cofinite part of $D$).
* *Countable $\pi$-weight, separable.* Every nonempty open set meets $D$ (if $V\ne\varnothing$ then
  $E$ is cofinite), so the singletons of $D$ form a countable $\pi$-base and $D$ is dense.
* *Not countably tight.* For $A\subseteq Z$ and $z\in Z$: $z\in\overline A^{X(Z)}$ iff every open
  $V\ni z$ of $Z$ meets $A$ iff $z\in\overline A^{Z}$. So a failure of countable tightness in $Z$
  is one in $X(Z)$.
* *$G_\delta$ space.* The closed sets are (i) $C\cup F$ with $C\subsetneq Z$ closed in $Z$ and
  $F\subseteq D$ finite, and (ii) $Z\cup G$ with $G\subseteq D$ arbitrary. In case (i), if
  $C\ne\varnothing$ write $C=\bigcap_n V_n$ ($V_n$ open in $Z$), and put
  $E_n=F\cup\{d_k:k\ge n\}$; then $V_n\cup E_n$ is open and $\bigcap_n(V_n\cup E_n)=C\cup F$ (the
  $Z$- and $D$-parts intersect separately). If $C=\varnothing$, $F$ is itself open. In case (ii),
  $Z\cup G=\bigcap_{d\notin G}\bigl(Z\cup(D\setminus\{d\})\bigr)$, a countable intersection of open
  sets.
* *Not KC, not $k_1$-Hausdorff.* For $z\ne z'$ in $Z$, the set $K=D\cup\{z,z'\}$ is compact (the
  member of a cover containing $z$ contains all but finitely many points of $D$). It is not
  Hausdorff (any neighbourhoods of $z,z'$ share a cofinite part of $D$), and $D\cup\{z\}$ is compact
  but not closed, since the only closed sets containing $D$ are of type (ii), so $\overline D=X(Z)$.
* *Not $k_2$-Hausdorff.* On $K=\omega+1$ let $f(n)=g(n)=d_n$, $f(\omega)=z$, $g(\omega)=z'$. Both
  are continuous ($d_n\to z$ and $d_n\to z'$), and the coincidence set $\omega$ is not closed in
  $\omega+1$.
* *Not countable dense homogeneous.* $D$ and $D\cup\{z\}$ are countable dense sets. A homeomorphism
  maps the set $D$ of isolated points onto itself, so it cannot carry $D$ onto $D\cup\{z\}$.

Easy extra values: $T_1$ (when $Z$ is $T_1$), not Hausdorff, separable, has a nontrivial convergent
sequence, not anticompact, not Lindelöf (when $Z$ is not), not countable spread. Confidence high.

(The plain sum `bing-example-h` ⊕ two-point indiscrete space settles the four separation thirds too,
but it is not separable, so it is vacuously CDH; $X(Z)$ covers all five.)

### N1b. Thirds sigma-compact, sigma-relatively-compact, menger, markov-menger, core-compact — OPEN (reduced)

**Lemma 1.** A Lindelöf $G_\delta$ space is hereditarily Lindelöf. *Proof.* Each open set is a
countable union of closed, hence Lindelöf, sets. $\blacksquare$ Each of σ-compact,
σ-relatively compact, Menger, Markov Menger implies Lindelöf.

**Lemma 2.** If $x\in\overline A$ but $x\notin\overline C$ for every countable $C\subseteq A$, then $A$
is not separable (a countable dense $C\subseteq A$ would give $x\in\overline A\subseteq\overline C$).

So any witness for the four Lindelöf thirds contains a non-separable hereditarily Lindelöf
$G_\delta$ subspace.

**Lemma 3 (core-compact reduces to σ-compact).** Let $X$ be a core-compact $G_\delta$ space and
$V\ll X$ open. Every open $W\subseteq V$ is a countable union of closed sets $F_n$, and each $F_n$
is compact: an open cover of $F_n$ together with $X\setminus F_n$ covers $X$, so finitely many members
cover $V\supseteq F_n$. Hence every open subset of $V$ is σ-compact. If countable tightness fails at
$x$ via $A$, take an open $V\ni x$ with $V\ll X$; then $x\in\overline{A\cap V}$ with no countable
witness, so $V$ is a σ-compact $G_\delta$ space of uncountable tightness. $\blacksquare$

**Lemma 4 (a converse).** If $R$ is a nonempty non-separable σ-compact $G_\delta$ space, then there is
a σ-compact $G_\delta$ space of uncountable tightness. *Construction:* $A=R\times\omega$ (sum of
copies $R_m$), $X=A\cup\{x\}$; let $\mathcal K$ be the closed subsets of $A$ contained in
$(R\times F)\cup\overline C$ for some finite $F\subseteq\omega$ and countable $C\subseteq A$
($\mathcal K$ is closed under finite unions and closed subsets). Open sets: open subsets of $A$, and
$\{x\}\cup W$ with $W$ open in $A$ and $A\setminus W\in\mathcal K$. Then $x\notin\overline C$ for
countable $C$ (use $K=\overline C$); $x\in\overline A$ because $A\subseteq(R\times F)\cup\overline C$
would make $R_m\subseteq\overline{C\cap R_m}$ for $m\notin F$; members of $\mathcal K$ are $G_\delta$
because $A$ is a $G_\delta$ space and open in $X$; and for a closed set $\{x\}\cup F$, its complement
$W$ is $\bigcup_{m,j}F_{m,j}$ with $F_{m,j}$ closed in $R_m$ (so in $\mathcal K$), whence
$\{x\}\cup F=\bigcap_{m,j}(X\setminus F_{m,j})$ with each $X\setminus F_{m,j}$ open. $X$ is σ-compact
(so σ-relatively compact, Menger, Markov Menger). $\blacksquare$

What remains: is there a σ-compact (or Lindelöf, Menger) $G_\delta$ space that is not separable, or
more precisely one of uncountable tightness? By Lemmas 1–2 a witness needs a non-separable
hereditarily Lindelöf $G_\delta$ subspace. Every construction I tried with "upward"
neighbourhoods on $\omega_1$ (countably incomplete neighbourhood filters, row partitions, tail
filters) gives either an uncountable discrete subspace or closed sets that are not $G_\delta$.
For regular spaces a hereditarily Lindelöf non-separable subspace is an L-space, so a regular
witness would at least involve L-space-type phenomena. I do not know the answer.
Confidence that this is the right reduction: high.

---

## N2. not-anticompact + not-has-nontrivial-convergent-sequence + third — IMPOSSIBLE

**Theorem N2.** A space with no nontrivial convergent sequence in which every compact subspace is
hereditarily Lindelöf is anticompact.

*Proof.* The proof of the recorded theorem `sequentially-discrete-hereditarily-lindelof-implies-anticompact`
uses sequential discreteness only through its fact (a): *every point $p$ has an open neighbourhood
missing infinitely many points of any given infinite set $S$*. That fact holds here: otherwise every
neighbourhood of $p$ contains all but finitely many points of $S$, and an injective enumeration of
$S$ converges to $p$. Fact (b) and the Zorn argument then go through verbatim for a compact subspace
$K$ (which is hereditarily Lindelöf and still has no nontrivial convergent sequence, since a
sequence converging in $K$ converges in $X$), so $K$ is finite. $\blacksquare$

Each third gives hereditarily Lindelöf compact subspaces:
* **countable, countably-infinite**: countable spaces are hereditarily Lindelöf.
* **countable-network**: a countable network passes to subspaces and gives hereditary Lindelöfness
  (choose one network member inside a cover member at each point; countably many are used).
* **hereditarily-lindelof**: directly.
* **locally-countable**: a compact $K$ is covered by finitely many countable open sets, so it is countable.
* **sigma-locally-finite-network**: traces on a compact $K$ of a σ-locally finite network form a
  σ-locally finite network of $K$; a locally finite family of nonempty sets in a compact space is
  finite (finitely many neighbourhoods each meeting finitely many members cover $K$), so $K$ has a
  countable network.

Minimal forbidden sets: {not anticompact, no nontrivial convergent sequence, hereditarily Lindelöf}
and the same with σ-locally finite network or locally countable in place of hereditarily Lindelöf
(the countable ones follow by recorded implications). This generalises the recorded hereditarily
Lindelöf and $G_\delta$ versions by dropping $T_1$. Confidence high.

---

## N3. not-countable-pi-weight + sigma-locally-finite-k-network + third — SPACE: closed extension of the countable ultrafilter space

Let $u$ be a free ultrafilter on $\mathbb N$ and $A=\mathbb N$ with open sets $u\cup\{\varnothing\}$
(a topology: $u$ is closed under supersets and finite intersections). Let $X=A^{+}=A\cup\{p\}$ be its
closed extension ($p$'s only neighbourhood is $X$).

* *$A$ is anticompact.* Let $K\subseteq\mathbb N$ be infinite. Split $K$ into two infinite pieces;
  one, $K_1$, is not in $u$. The sets $(\mathbb N\setminus K_1)\cup\{k\}$, $k\in K_1$, belong to $u$ and
  cover $K$, but finitely many miss points of $K_1$.
* *Uncountable $\pi$-weight.* The nonempty open sets of $X$ inside a set $U\in u$ are members of $u$.
  Given countably many $V_n\in u$, choose distinct points $a_n,b_n\in V_n$ (all different); one of
  $\{a_n\}$, $\{b_n\}$, say $\{a_n\}$, is not in $u$, and $U=\mathbb N\setminus\{a_n\}\in u$ contains
  no $V_n$. So neither $A$ nor $X$ has a countable $\pi$-base.
* *Countable $k$-network.* A compact set containing $p$ lies only in the open set $X$; a compact set
  missing $p$ is a compact subset of the open subspace $A$, hence finite. So
  $\{\{n\}:n\in\mathbb N\}\cup\{X\}$ is a countable, hence σ-locally finite, $k$-network.
* *Compact* (every cover contains $X$), so countably compact and ω-bounded (closed subsets of a
  compact space are compact). *Sequentially compact* by the recorded
  `compact-countable-implies-sequentially-compact`. *σ-locally compact*: compact, and $X$ is a
  compact neighbourhood of every point.

Extra values: countable, $T_0$, not $T_1$ ($\{n\}$ is not closed), separable. One space settles all
five combinations. Confidence high.

---

## N4. locally-countable + not-sigma-locally-finite-network + third

### N4a. Thirds hereditarily-paracompact, strongly-paracompact — IMPOSSIBLE

**Theorem.** If the cover of a locally countable space by its countable open sets has a locally
finite open refinement, the space has a σ-locally finite network.

*Proof.* Let $\mathcal V$ be such a refinement; each $V\in\mathcal V$ is countable; fix surjections
$v_V:\omega\to V$ (nonempty $V$). Put $\mathcal N_n=\{\{v_V(n)\}:V\in\mathcal V\}$. A point has a
neighbourhood meeting only finitely many $V$, hence only finitely many members of $\mathcal N_n$. The
union of the $\mathcal N_n$ is the set of all singletons, a network. $\blacksquare$

Hereditarily paracompact implies paracompact; a star-finite open refinement is locally finite
(each point lies in a member meeting only finitely many members). Minimal forbidden sets:
{locally-countable, paracompact, not σ-LF network} and {locally-countable, strongly-paracompact,
not σ-LF network}. Confidence high.

### N4b. Thirds finitely-many-orbits, open-orbits — SPACE: the long rational ray $L=\omega_1\times_{\mathrm{lex}}([0,1)\cap\mathbb Q)$

$L$ is the set $\omega_1\times([0,1)\cap\mathbb Q)$ in the lexicographic order, with the order topology.
* *Locally countable*: an open interval with endpoints $(\beta,q)<(\alpha,r)$ involves only levels
  $\le\alpha$, so is countable.
* *Homogeneous.* For an irrational $r\in(0,1)$ the initial segment $I_\alpha=\{y<(\alpha,r)\}$ has no
  supremum in $L$ and its complement has no infimum, so it is clopen. It is countable, metrizable
  (a countable LOTS, open subspace) and has no isolated points (the order is dense: between
  $(\alpha,q)$ and $(\alpha+1,0)$ lie the points $(\alpha,q')$, $q<q'<1$), so by Sierpiński's theorem
  it is homeomorphic to $\mathbb Q$, which is homogeneous. Any two points lie in a common $I_\alpha$; a
  homeomorphism of $I_\alpha$ carrying one to the other, extended by the identity, is a homeomorphism
  of $L$. So $L$ has one orbit: finitely many orbits and open orbits.
* *No σ-locally finite network.* $M=\{(\lambda,0):\lambda<\omega_1\text{ limit}\}$ is closed (a
  limit of points $(\lambda_n,0)$, $\lambda_n\uparrow\lambda$, is $(\lambda,0)$) and, since the
  intervals of $L$ trace to order intervals of $M$, it is homeomorphic to the ordinal space
  $\omega_1$ (order type of the countable limits). The recorded `omega-one` has no σ-locally finite
  network, and such networks pass to subspaces (traces), so $L$ has none.

Extra values: Hausdorff, monotonically normal (LOTS), zero-dimensional (the $I_\alpha$ and their
differences), first countable, cardinality $\aleph_1$, contains a closed copy of $\omega_1$ (so not
paracompact, not realcompact, not Lindelöf). Confidence high.

### N4c. Third hereditarily-realcompact — OPEN

Hereditarily realcompact spaces are Tychonoff. A witness must be locally countable, Tychonoff, every
subspace realcompact, and (by N4a) not paracompact. Locally countable submetrizable Tychonoff spaces of
size $\le\mathfrak c$ are hereditarily realcompact (round 1), so it would suffice to find a locally
countable submetrizable Tychonoff space with no σ-locally finite network. Candidates I could not
settle: ladder-system spaces on $\omega_1$ (no σ-LF network would need the successors not to be
σ-closed-discrete, which I could not decide, and submetrizability is unclear) and trees such as
$\sigma\mathbb Q$ with the interval topology (submetrizability and the σ-space property need facts
about non-special trees that I would have to cite). Spaces of the form
countable-plus-closed-discrete (Ψ-spaces, rational Niemytzki plane) all have σ-LF networks of
singletons.

---

## N5. Local countability with realcompactness, cardinality

### N5a. hereditarily-realcompact + locally-countable + not-sigma-space — OPEN

Since hereditarily realcompact implies regular Hausdorff, "not σ-space" here means "no σ-LF
network", which is exactly N4c.

### N5b. hereditarily-realcompact + locally-countable + not-submetrizable — OPEN

A witness cannot be paracompact: a paracompact locally countable space is a sum of countable clopen
pieces (locally Lindelöf paracompact spaces are sums of Lindelöf clopen subspaces), a countable
Tychonoff space is submetrizable (countably many real functions separate its countably many pairs of
points), and a sum of submetrizable spaces is submetrizable. Nor can it be hereditarily Lindelöf
(locally countable + Lindelöf ⇒ countable). I found no non-paracompact candidate whose
hereditary realcompactness I could prove without submetrizability.

### N5c. not-cardinality-at-most-c + locally-countable + countable-spread / hereditarily-separable — IMPOSSIBLE

**Theorem.** A locally countable space of countable spread has at most $\aleph_1$ points.

*Proof.* Suppose $|X|\ge\aleph_2$; fix a countable open $V_x\ni x$ for each $x$. Choose
$x_\alpha$ ($\alpha<\omega_2$) by recursion with $x_\alpha\notin\bigcup_{\beta<\alpha}V_{x_\beta}$,
possible since that union has at most $\aleph_1$ points. Then $x_\alpha\notin V_{x_\beta}$ for
$\beta<\alpha$. Colour $\omega_2$ with $\omega_1$ colours by recursion: give $\alpha$ a colour not used by
the countably many $\beta<\alpha$ with $x_\beta\in V_{x_\alpha}$. Some colour class $S$ has $\aleph_2$
elements, and for $\beta<\alpha$ in $S$ neither $x_\beta\in V_{x_\alpha}$ nor $x_\alpha\in V_{x_\beta}$.
So $V_{x_\alpha}\cap\{x_\gamma:\gamma\in S\}=\{x_\alpha\}$: an uncountable discrete subspace, contrary
to countable spread. $\blacksquare$

Hereditarily separable spaces have countable spread (a discrete separable space is countable), and
$\aleph_1\le\mathfrak c$. Minimal forbidden set: {locally-countable, countable-spread, not
cardinality-at-most-c}. No separation axiom used. Confidence high.

---

## N6. core-compact + nowhere-locally-compact + third — SPACE: `countable-branch-space` × `closed-ordinal-c-plus`

Let $B=$ `countable-branch-space` (recorded: core-compact, nowhere locally compact) and
$Y=[0,\mathfrak c^+]$ (recorded: compact Hausdorff).

* *Core-compact.* Lemma: the product of a core-compact space $B$ and a space $Y$ in which every point
  has a base of compact neighbourhoods is core-compact. Given $(b,y)\in U\times V$, take
  $b\in U'\ll U$ and $y\in V'\subseteq K\subseteq V$ with $V'$ open, $K$ compact. For an open cover
  $\mathcal O$ of $U\times V$ and $y'\in K$, the open sets $G$ with $G\times H\subseteq O$ for some
  $O\in\mathcal O$ and open $H\ni y'$ cover $U$; finitely many cover $U'$; intersect their $H$'s to
  get $H(y')$. Finitely many $H(y')$ cover $K\supseteq V'$, so finitely many members of $\mathcal O$
  cover $U'\times V'$. Thus $U'\times V'\ll U\times V$.
* *Nowhere locally compact.* A compact neighbourhood $N$ of $(b,y)$ would project to a compact set
  containing an open neighbourhood of $b$.
* *Thirds.* $Y$ embeds as $\{b_0\}\times Y$, and countable tightness, hereditary separability, a
  countable network and a σ-LF network all pass to subspaces. $Y$ fails each: $\mathfrak c^+\in
  \overline{[0,\mathfrak c^+)}$ but every countable subset of $[0,\mathfrak c^+)$ is bounded, so it is not countably
  tight; its successor ordinals form a discrete subspace of size $\mathfrak c^+$, so it is not
  hereditarily separable and (since a countable network makes every subspace separable) has no
  countable network; being compact, a σ-LF network would be countable. Finally $|B\times Y|=\mathfrak c^+$.

One space settles all five combinations. Confidence high.

---

## N7. not-has-nontrivial-convergent-sequence + not-sigma-locally-finite-k-network + sigma-locally-finite-network — IMPOSSIBLE

By Theorem N2 (σ-LF network case) such a space is anticompact, and the recorded
`anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network` gives a σ-LF
$k$-network. Minimal forbidden set as stated. Confidence high.

---

## N8a. not-gdelta-points + k-omega-3-space + not-omega-bounded — SPACE: $[0,\omega_1]\oplus\mathbb N$

Take the sum of the closed ordinal space $[0,\omega_1]$ (compact Hausdorff) and the discrete
naturals. With $K_n=[0,\omega_1]\cup\{0,\dots,n\}$ (compact Hausdorff), a set whose traces on all
$K_n$ are closed has closed trace on $[0,\omega_1]$ and is therefore closed in the sum: a
$k_{\omega,3}$-space. $\overline{\mathbb N}=\mathbb N$ is not compact: not ω-bounded. $\{\omega_1\}$ is
not $G_\delta$: a countable family of open sets containing $\omega_1$ contains sets $(\alpha_n,\omega_1]$,
whose intersection contains $(\sup\alpha_n,\omega_1]$. Extra: normal, locally compact, σ-compact,
not first countable, scattered. Confidence high.

## N8b. not-countable-tightness + embedded-arc-connected + hereditarily-lindelof — SPACE: `uniform-cone-cocountable-reals`

$C=C_u(Z)$, $Z$ the cocountable real line (recorded: hereditarily Lindelöf, not countably tight).
* *Not countably tight*: $Z\times\{1\}$ is a subspace homeomorphic to $Z$ (operator page), and
  tightness is hereditary.
* *Hereditarily Lindelöf*: $Z\times(0,1]$ is: given a family of boxes $(Z\setminus C_i)\times I_i$,
  for each rational interval $J$ pick countably many $i$ with $J\subseteq I_i$ whose $Z$-parts have
  the same union as all such $i$ ($Z$ is hereditarily Lindelöf); these countably many boxes have the
  same union. Adding the single point $v$ keeps every open subspace Lindelöf.
* *Connected by embedded arcs*: the segment $\{x\}\times(0,1]\cup\{v\}$ has the Euclidean topology on
  $\{x\}\times(0,1]$ (product topology) and neighbourhoods $\{v\}\cup\{x\}\times(0,\varepsilon)$ at
  $v$ (each $\{v\}\cup Z\times(0,\varepsilon)$ is open), so it is an arc; two segments meet only at
  $v$ and their union has neighbourhoods $\{v\}\cup\{x,y\}\times(0,\varepsilon)$ at $v$, so it is an
  arc too. Any two points lie on one segment or on such a union.
Extra: not Hausdorff, path connected, contractible-type cone values as recorded. Confidence high.

---

## N9. locally-path-connected + scattered + not-well-based / not-compact-open-basis — SPACE: the Khalimsky fan

Let $R=\{1,2,3,\dots\}$ be the Khalimsky ray (odd $n$: $\{n\}$ open; even $n$: minimal neighbourhood
$\{n-1,n,n+1\}$). Let $F=\{\infty\}\cup R\times\omega$, where $U$ is open iff each
$U\cap(R\times\{i\})$ is open in $R$ and, if $\infty\in U$, $U\supseteq[n_i,\infty)\times\{i\}$ for some
$n_i$, for every $i$. (A topology: both conditions survive unions and finite intersections.) For
$f:\omega\to$ odd numbers, $B(f)=\{\infty\}\cup\bigcup_i[f(i),\infty)\times\{i\}$ is open, and these
form a base at $\infty$.

* *Locally path connected.* The Khalimsky map $\kappa:\mathbb R\to\mathbb Z$ (odd $n$ on
  $(n-\tfrac12,n+\tfrac12)$, even $n$ on $[n-\tfrac12,n+\tfrac12]$) is continuous. For $(m,i)\in B(f)$,
  $p(s)=(\kappa(m-1+1/s),i)$ for $s\in(0,1]$, $p(0)=\infty$ is a path in $B(f)$ from $\infty$ to
  $(m,i)$: at $0$ a basic neighbourhood pulls back to a set containing $[0,\delta)$. Minimal
  neighbourhoods of ray points are Khalimsky arcs, path connected via $\kappa$.
* *Scattered.* A nonempty $S$ containing an odd ray point has that point isolated; otherwise an even
  ray point of $S$ is isolated by its minimal neighbourhood; otherwise $S=\{\infty\}$.
* *No basis of compact open sets.* No open $W\ni\infty$ is compact: it contains $B(g)$; cover $W$ by
  $B(g+2)\cap W$ and minimal neighbourhoods; the points $(g(i),i)$, $i\in\omega$, each need their own set.
* *Not well-based.* A base $W_\xi$ at $\infty$ well-ordered by reverse inclusion gives functions
  $f_\xi(i)=\min\{n:[n,\infty)\times\{i\}\subseteq W_\xi\}$, nondecreasing in $\xi$ and cofinal in
  $(\omega^\omega,\le$ pointwise$)$. No such chain exists: a last element would dominate everything;
  countable cofinality gives countably many functions pointwise dominating all, refuted by
  diagonalisation; uncountable cofinality: the stages at which $f_\xi(0)$ first exceeds $0,1,2,\dots$
  have a supremum before the end, where $f_\xi(0)$ would exceed every integer.

Extra: countable, $T_0$, not $T_1$, not first countable, Alexandrov at every point but $\infty$.
Confidence high.

---

## N10. Homotopy leftovers

### N10a. acyclic + finite-fundamental-group + not-simply-connected — SPACE: Poincaré homology sphere minus an open ball

Let $G\subset SU(2)\cong S^3$ be the preimage of the icosahedral rotation group $A_5\subset SO(3)$ under
the double cover; $|G|=120$. $G$ is perfect: $G/\{\pm1\}\cong A_5$ is perfect, so $[G,G]\{\pm1\}=G$; if
$-1\notin[G,G]$ then $[G,G]\cong A_5$ would contain an element of order 2, but $-1$ is the only
element of order 2 in $SU(2)$. $G$ acts freely on $S^3$, so $P=G\backslash S^3$ is a closed orientable
3-manifold with $\pi_1(P)=G$ (covering theory, $S^3$ simply connected), $H_1(P)=G^{ab}=0$,
$H_2(P)\cong H^1(P)=0$ (Poincaré duality, universal coefficients), $H_3(P)=\mathbb Z$. Remove an open
ball: $X=P\setminus B$ has $\pi_1(X)=G$ (van Kampen, $S^2$ simply connected), and Mayer–Vietoris with
$H_3(P)\to H_2(S^2)$ an isomorphism gives $H_1(X)=H_2(X)=H_3(X)=0$. So $X$ is acyclic, with finite
nontrivial $\pi_1$. (Equivalently round 1's presentation complex $K$ of $\langle s,t\mid (st)^2=s^3=t^5\rangle$.)
Compact metrizable manifold with boundary, cardinality $\mathfrak c$. Confidence high (standard
algebraic topology).

### N10b. not-acyclic + aspherical + rationally-acyclic; and N10c with third aspherical or not-cardinality-c — SPACE: $\mathbb{RP}^\infty$ and $\mathbb{RP}^\infty\times I_{2^{\mathfrak c}}$

$\mathbb{RP}^\infty$ is covered by the contractible $S^\infty$, so $\pi_n=0$ for $n\ge2$: aspherical. Its
cellular chain complex $\mathbb Z\xleftarrow0\mathbb Z\xleftarrow2\mathbb Z\xleftarrow0\mathbb Z\xleftarrow2\cdots$
gives $H_{2k+1}=\mathbb Z/2$, $H_{2k}=0$ ($k\ge1$): not acyclic, rationally acyclic (with $\mathbb Q$ the
maps $2$ are isomorphisms), homology nonzero in infinitely many degrees, so not finitely generated
total homology. Cardinality $\mathfrak c$. For the third not-cardinality-c, take the product with an
indiscrete space $I$ of size $2^{\mathfrak c}$: the projection is a homotopy equivalence (any map into
$I$ is continuous, so $((x,i),t)\mapsto(x,i)$ for $t<1$, $(x,i_0)$ at $t=1$ is a homotopy), so all
homotopy and homology values are kept and the cardinality is $2^{\mathfrak c}$.

### N10c (third trivial-first-homology) — SPACE: countable CW wedge of Moore spaces $M(\mathbb Z/2,2)=S^2\cup_2e^3$

Cellular homology: $\tilde H_*=\bigoplus_n\tilde H_*(M)$, so $H_1=0$, $H_2=\bigoplus_{\mathbb N}\mathbb Z/2$
(not finitely generated), $H_n=0$ otherwise; rationally acyclic; path connected (indeed simply
connected by van Kampen for CW wedges of simply connected complexes). Confidence high.

### N10d/N10e. not-acyclic + unique-path-class + not-core-compact / not-locally-compact; not-core-compact + not-rationally-acyclic + simply-connected / unique-path-class — SPACE: $S^2\times\mathbb R^\omega$

$\mathbb R^\omega$ (product topology) is contractible and metrizable, so $S^2\times\mathbb R^\omega\simeq S^2$:
simply connected (hence unique path class), $H_2=\mathbb Z$ (not acyclic, not rationally acyclic).
Not locally compact: a compact neighbourhood would project onto a compact neighbourhood in
$\mathbb R^\omega$, whose basic open sets contain whole lines. Not core-compact: Hausdorff spaces are
sober, and quasi-sober core-compact spaces are locally compact (round 1). Confidence high.

### N10f. not-finite-fundamental-group + not-k2-space; not-k1-space + not-torsion-free-homology — SPACE: `circle` ⊕ `real-projective-plane` ⊕ `arens-fort-space`

$\pi_1$ at a point of the circle is $\mathbb Z$; $H_1\supseteq H_1(\mathbb{RP}^2)=\mathbb Z/2$ (homology of a
sum is the direct sum). `arens-fort-space` is recorded not $k_1$ and not $k_2$; a witness set $A$
inside the clopen summand still witnesses it in the sum: a compact subspace (resp. the preimage of
the summand under a map from a compact Hausdorff space) splits along the clopen summands, so the
test on $A$ reduces to tests in Arens–Fort, and $A$ is not closed. Confidence high.

---

```json
[
 {"literals": {"countable-tightness": false, "gdelta-space": true, "countable-pi-weight": true, "k1-hausdorff": false, "k2-hausdorff": false, "kc-space": false, "countable-dense-homogeneous": false, "separable": true, "t1": true, "t2": false, "has-nontrivial-convergent-sequence": true, "anticompact": false}, "verdict": "space", "statement": "Countable dense extension X(Z) of bing-example-h: Z plus a countable set D of isolated points, open sets V u E with E cofinite in D when V is nonempty", "confidence": "high"},
 {"literals": {"countable-tightness": false, "gdelta-space": true, "sigma-compact": true}, "verdict": "open", "statement": "Lindelof G-delta spaces are hereditarily Lindelof and a witness needs a non-separable HL G-delta subspace; a non-separable sigma-compact G-delta space would give a witness (row construction); no such space found", "confidence": "medium"},
 {"literals": {"countable-tightness": false, "gdelta-space": true, "menger": true}, "verdict": "open", "statement": "Same reduction as the sigma-compact case (Menger implies Lindelof)", "confidence": "medium"},
 {"literals": {"countable-tightness": false, "gdelta-space": true, "core-compact": true}, "verdict": "open", "statement": "A core-compact witness contains an open sigma-compact G-delta subspace of uncountable tightness, so this reduces to the sigma-compact case", "confidence": "medium"},
 {"literals": {"anticompact": false, "has-nontrivial-convergent-sequence": false, "hereditarily-lindelof": true}, "verdict": "impossible", "statement": "A space with no nontrivial convergent sequence whose compact subspaces are hereditarily Lindelof is anticompact", "confidence": "high"},
 {"literals": {"anticompact": false, "has-nontrivial-convergent-sequence": false, "sigma-locally-finite-network": true}, "verdict": "impossible", "statement": "Compact subspaces of a space with a sigma-locally finite network have countable networks, so Theorem N2 applies", "confidence": "high"},
 {"literals": {"anticompact": false, "has-nontrivial-convergent-sequence": false, "locally-countable": true}, "verdict": "impossible", "statement": "Compact subsets of a locally countable space are countable, so Theorem N2 applies", "confidence": "high"},
 {"literals": {"countable-pi-weight": false, "sigma-locally-finite-k-network": true, "compact": true, "countably-compact": true, "sequentially-compact": true, "omega-bounded": true, "sigma-locally-compact": true, "countable": true, "t0": true, "t1": false}, "verdict": "space", "statement": "Closed extension of the countable ultrafilter space (N with open sets the members of a free ultrafilter)", "confidence": "high"},
 {"literals": {"locally-countable": true, "paracompact": true, "sigma-locally-finite-network": false}, "verdict": "impossible", "statement": "A locally countable paracompact space has a sigma-locally finite network of singletons", "confidence": "high"},
 {"literals": {"locally-countable": true, "strongly-paracompact": true, "sigma-locally-finite-network": false}, "verdict": "impossible", "statement": "A locally countable strongly paracompact space has a sigma-locally finite network of singletons", "confidence": "high"},
 {"literals": {"locally-countable": true, "sigma-locally-finite-network": false, "finitely-many-orbits": true, "open-orbits": true, "homogeneous": true, "t2": true, "linearly-orderable": true, "first-countable": true, "paracompact": false}, "verdict": "space", "statement": "Long rational ray: omega_1 x ([0,1) cap Q) in the lexicographic order topology", "confidence": "high"},
 {"literals": {"locally-countable": true, "sigma-locally-finite-network": false, "hereditarily-realcompact": true}, "verdict": "open", "statement": "Needs a non-paracompact locally countable hereditarily realcompact space; a locally countable submetrizable Tychonoff space without a sigma-LF network would do", "confidence": "low"},
 {"literals": {"hereditarily-realcompact": true, "locally-countable": true, "sigma-space": false}, "verdict": "open", "statement": "Equivalent here to the previous open combination", "confidence": "low"},
 {"literals": {"hereditarily-realcompact": true, "locally-countable": true, "submetrizable": false}, "verdict": "open", "statement": "A witness cannot be paracompact or Lindelof; not settled", "confidence": "low"},
 {"literals": {"locally-countable": true, "countable-spread": true, "cardinality-at-most-c": false}, "verdict": "impossible", "statement": "A locally countable space of countable spread has at most aleph_1 points", "confidence": "high"},
 {"literals": {"core-compact": true, "nowhere-locally-compact": true, "countable-network": false, "countable-tightness": false, "hereditarily-separable": false, "sigma-locally-finite-network": false, "cardinality-at-most-c": false}, "verdict": "space", "statement": "countable-branch-space x closed-ordinal-c-plus", "confidence": "high"},
 {"literals": {"has-nontrivial-convergent-sequence": false, "sigma-locally-finite-network": true, "sigma-locally-finite-k-network": false}, "verdict": "impossible", "statement": "No nontrivial convergent sequence plus a sigma-LF network gives anticompactness (Theorem N2), hence a sigma-LF k-network", "confidence": "high"},
 {"literals": {"gdelta-points": false, "k-omega-3-space": true, "omega-bounded": false, "t2": true, "sigma-compact": true, "locally-compact": true}, "verdict": "space", "statement": "Sum of [0, omega_1] and the discrete naturals", "confidence": "high"},
 {"literals": {"countable-tightness": false, "embedded-arc-connected": true, "hereditarily-lindelof": true, "t2": false}, "verdict": "space", "statement": "uniform-cone-cocountable-reals", "confidence": "high"},
 {"literals": {"locally-path-connected": true, "scattered": true, "well-based": false, "compact-open-basis": false, "first-countable": false, "countable": true, "t0": true, "t1": false}, "verdict": "space", "statement": "Khalimsky fan: countably many Khalimsky rays converging to a common point, sequential-fan neighbourhoods", "confidence": "high"},
 {"literals": {"acyclic": true, "finite-fundamental-group": true, "simply-connected": false}, "verdict": "space", "statement": "Poincare homology sphere minus an open ball (pi_1 the binary icosahedral group, order 120)", "confidence": "high"},
 {"literals": {"acyclic": false, "aspherical": true, "rationally-acyclic": true, "finitely-generated-homology": false, "cardinality-c": true}, "verdict": "space", "statement": "Infinite real projective space RP^infinity", "confidence": "high"},
 {"literals": {"acyclic": false, "aspherical": true, "rationally-acyclic": true, "finitely-generated-homology": false, "cardinality-c": false}, "verdict": "space", "statement": "RP^infinity x an indiscrete space of cardinality 2^c", "confidence": "high"},
 {"literals": {"rationally-acyclic": true, "finitely-generated-homology": false, "trivial-first-homology": true, "simply-connected": true, "aspherical": false}, "verdict": "space", "statement": "Countable CW wedge of Moore spaces M(Z/2,2)", "confidence": "high"},
 {"literals": {"acyclic": false, "rationally-acyclic": false, "unique-path-class": true, "simply-connected": true, "core-compact": false, "locally-compact": false, "t2": true}, "verdict": "space", "statement": "S^2 x R^omega", "confidence": "high"},
 {"literals": {"finite-fundamental-group": false, "k2-space": false, "k1-space": false, "torsion-free-homology": false}, "verdict": "space", "statement": "circle + real-projective-plane + arens-fort-space (disjoint sum)", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
