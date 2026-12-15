# Round 2, cluster M: strongly connected spaces and normality without T1

Conventions are those of the property pages: no separation axiom is built into normality,
collectionwise normality, shrinking, paracompactness, etc. "Ultraconnected" means any two nonempty
closed sets meet. $x\le y$ means $x\in\overline{\{y\}}$ (specialisation); open sets are up-sets
for $\le$, and every continuous $f:X\to\mathbb R$ satisfies $x\le y\Rightarrow f(x)=f(y)$ (since
$f(x)\in\overline{\{f(y)\}}=\{f(y)\}$).

## 0. Basic lemmas used throughout (all proved here)

**L1 (normal + strongly connected = ultraconnected).** Urysohn's lemma needs only normality (no
T1): disjoint closed $A,B$ in a normal space are separated by a continuous $f:X\to[0,1]$. If $X$
is strongly connected, $f$ is constant, so $A$ or $B$ is empty. Hence a normal strongly connected
space is ultraconnected. Conversely ultraconnected spaces are normal (vacuously) and strongly
connected ($f^{-1}(a)$, $f^{-1}(b)$ would be disjoint nonempty closed sets).

**L2 (the normality-type properties imply normality).**
- CWN ⇒ normal: two disjoint closed sets form a discrete family (a point outside $A$ has the
  neighbourhood $X\setminus A$, which meets at most $B$).
- Hereditarily CWN ⇒ CWN ⇒ normal.
- Shrinking ⇒ normal: for disjoint closed $A,B$ shrink the cover $\{X\setminus A,X\setminus B\}$ to
  open $W_1\cup W_2=X$ with $\overline{W_1}\subseteq X\setminus A$, $\overline{W_2}\subseteq
  X\setminus B$; then $A\subseteq X\setminus\overline{W_1}$, $B\subseteq X\setminus\overline{W_2}$,
  and these open sets are disjoint because their intersection misses $W_1\cup W_2=X$.
- Strongly CWN ⇒ normal: for disjoint closed $A,B$ the set $R=(X\setminus A)^2\cup(X\setminus B)^2$
  is a neighbourhood of the diagonal. Take $S$ with $S\circ S\subseteq R$ and, for each $x$, an open
  $V_x\ni x$ with $V_x\times V_x\subseteq S$. Put $U=\bigcup_{a\in A}V_a$, $V=\bigcup_{b\in B}V_b$.
  If $y\in V_a\cap V_b$ then $(a,y),(y,b)\in S$, so $(a,b)\in R$, impossible as $a\in A$, $b\in B$.

**L3 (ultraconnected spaces).** Let $X$ be ultraconnected.
- (a) *CWN:* members of a discrete family are pairwise disjoint (a common point would have no
  neighbourhood meeting only one), so at most one member is nonempty; take $U=X$ for it.
- (b) *Strongly CWN:* any neighbourhood $R$ of the diagonal contains $\bigcup_x V_x\times V_x$ with
  $V_x\ni x$ open. Given $a,b$, ultraconnectedness gives $x\in\overline{\{a\}}\cap\overline{\{b\}}$;
  every open set containing $x$ contains $a$ and $b$, so $(a,b)\in V_x\times V_x\subseteq R$. So
  $R=X\times X$ and $S=X\times X$ works.
- (c) *Ultranormal:* of two disjoint closed sets one is empty; take $U=\emptyset$ or $X$.
- (d) *Shrinking forces a point with only neighbourhood $X$:* if $W$ is open, $U\ne X$ open and
  $\overline W\subseteq U$, then $\overline W$ and $X\setminus U$ are disjoint closed sets and
  $X\setminus U\neq\emptyset$, so $W=\emptyset$. So in a shrinking of any open cover only the members
  equal to $X$ get nonempty $W_U$: every open cover of a nonempty ultraconnected shrinking space
  contains $X$. In particular $X$ is compact, and (applying this to the cover by all proper open
  sets) some point has $X$ as its only neighbourhood.
- (e) *Path connected:* if $z\le x$ then $t\mapsto x$ ($t>0$), $0\mapsto z$ is a path (the preimage
  of an open set is $\emptyset$, $(0,1]$ or $[0,1]$, since open sets containing $z$ contain $x$).
  Any $x,y$ have $z\in\overline{\{x\}}\cap\overline{\{y\}}$, so $x$ and $y$ are joined through $z$.

**L4 (hereditarily ultraconnected).** If $\le$ is total (any two points comparable), every subspace
is ultraconnected (a nonempty closed set contains the closure of each of its points; point closures
form a chain), hence every subspace is CWN: $X$ is hereditarily CWN.

**L5 (connected + star-finite).** If $X$ is connected and $\mathcal V$ is an open cover of nonempty
sets each meeting only finitely many members, then $\mathcal V$ is countable (members at chain
distance $\le d$ from a fixed member form a finite set, the union of the chain class is open and
its complement is the union of the other classes, also open).

---

## 1. strongly-connected + (paracompact | hereditarily-paracompact | strongly-paracompact) + (not-lindelof | not-menger | not-markov-menger | not-strategically-menger | not-sigma-relatively-compact)

Recall σ-relatively compact ⇒ Markov Menger ⇒ strategically Menger ⇒ Menger ⇒ Lindelöf (on turn
$n$ pick finitely many members of the current cover covering $A_n$). So a non-Lindelöf example
settles all five thirds, and a non-Menger example settles the last four.

### 1a. strongly-paracompact + not-lindelof — IMPOSSIBLE (strongly connected not needed)

**Theorem.** Every connected strongly paracompact space is Lindelöf.
*Proof.* Given an open cover, take a star-finite open refinement, discard empty members; by L5 it is
countable; choosing for each member a cover member containing it gives a countable subcover. ∎

### 1b. paracompact / hereditarily paracompact + all five thirds — SPACE: the Khalimsky hedgehog $H_{\omega_1}$

*Construction.* Let $K$ be the Khalimsky ray on $\omega=\{0,1,2,\dots\}$: odd points are open, an
even $n$ has the minimal neighbourhood $M(n)=\{n-1,n,n+1\}\cap\omega$ (so $M(0)=\{0,1\}$). Let $I$ be
a set of size $\aleph_1$, $S_i$ ($i\in I$) disjoint copies of $K$, and $X=\{c\}\cup\bigcup_i S_i$.
For $g:I\to\omega$ put $T_g=\bigcup_i\{n\in S_i:n\ge g(i)\}$. Declare $O\subseteq X$ open iff
each $O\cap S_i$ is Khalimsky-open and, if $c\in O$, $O\supseteq T_g$ for some $g$. This family is
closed under unions and finite intersections ($T_g\cap T_h=T_{\max(g,h)}$). For odd-valued $g$,
$N_g=\{c\}\cup T_g$ is open (a Khalimsky tail $[k,\infty)$ is open iff $k$ is odd), and these form a
neighbourhood base at $c$. Each $M(x)$ ($x$ a spine point) is contained in every open set containing $x$.

*Strongly connected.* A continuous $f$ is constant on each spine (consecutive points are
$\le$-comparable), say $a_i$ on $S_i$. Every neighbourhood of $c$ meets every spine, so for each
$\varepsilon$ all $a_i$ lie within $\varepsilon$ of $f(c)$. Hence $f$ is constant.

*Paracompact.* Let $\mathcal U$ be an open cover; $c\in U_0\in\mathcal U$ and $U_0\supseteq N_g$ with
$g$ odd. Let $\mathcal R=\{N_g\}\cup\{M(x):x\in S_i,\ x<g(i),\ i\in I\}$. It covers $X$, refines
$\mathcal U$, and is locally finite: $N_{g+2}$ meets only $N_g$ (because $M(x)\subseteq[0,g(i)]$ for
$x<g(i)$), and $M(y)$ meets only $N_g$ and the $M(x)$ with $|x-y|\le2$ on the same spine.

*Hereditarily paracompact.* For $Y\subseteq X$: if $c\notin Y$, $Y$ is the disjoint sum of the
$Y\cap S_i$ (each $S_i$ is open), and in an Alexandrov space whose minimal neighbourhoods $M(x)\cap Y$
meet only finitely many others the cover by minimal neighbourhoods refines every cover and is
locally finite. If $c\in Y$, run the argument above with $N_g\cap Y$ and $M(x)\cap Y$.

*Not Lindelöf.* In the cover $\{N_1\}\cup\{M(x)\}$ the only member containing the point $0\in S_i$
is $M(0)\subseteq S_i$; there are $\aleph_1$ of these.

Hence not Menger, not Markov Menger, not strategically Menger, not σ-relatively compact.
Also: T0, not T1 (Khalimsky), not separable and not ccc (the open points $1\in S_i$), not strongly
paracompact (by 1a). Confidence: high.

### 1c. strongly-paracompact + (not-menger | not-markov-menger | not-strategically-menger | not-sigma-relatively-compact) — SPACE: the Khalimsky Baire tree $T_B$

*Construction.* Let $\mathbb T=\omega^{<\omega}$ and $B=\omega^\omega$. Make a locally finite graph $G$:
vertices are the nodes $t\in\mathbb T$ and "comb" vertices $c_{t,k}$ ($t\in\mathbb T$, $k\in\omega$);
edges $t\!-\!c_{t,0}$, $c_{t,k}\!-\!c_{t,k+1}$, $c_{t,k}\!-\!t^\frown k$. It is a tree, every vertex
has degree $\le 3$. The *cone* of $s\in\mathbb T$, $\mathrm{cone}(s)$, consists of the nodes $t\supseteq s$,
the comb vertices $c_{t,k}$ with $t\supseteq s$, and the edges between them; $[s]\subseteq B$ is the
cylinder. Points of $X$: vertices, edges (as points) and branches $x\in B$. $O$ is open iff (i) every
edge point in $O$ has both endpoints in $O$; (ii) every $x\in O\cap B$ has $n$ with
$N_{x|n}:=\mathrm{cone}(x|n)\cup[x|n]\subseteq O$. This is a topology (intersections: take the larger
$n$), vertices are open points, an edge $e$ has minimal neighbourhood $M(e)=\{e\}\cup\{\text{endpoints}\}$,
and $N_s$ is open for every $s$.

*Strongly connected.* $f$ is constant on the tree part (an edge point lies below its endpoints).
Every neighbourhood of a branch $x$ contains the nodes $x|m$ for large $m$, so $f(x)$ equals that
constant too.

*Not Menger.* $B$ is closed (its complement is a union of minimal neighbourhoods) and its subspace
topology has the cylinders as base, so it is the Baire space, which is not Menger; closed subspaces of
Menger spaces are Menger. Hence also not Markov/strategically Menger, not σ-relatively compact.

*Strongly paracompact.* Given an open cover $\mathcal U$, let $S=\{s: N_s\subseteq U$ for some
$U\in\mathcal U\}$; $S$ is closed under extension and every branch has an initial segment in $S$. Let
$C$ be the set of minimal elements of $S$: an antichain met by every branch, and every node is
comparable with an element of $C$. Let $\mathcal R=\{N_s:s\in C\}\cup\{M(e): e$ an edge not in any
$\mathrm{cone}(s)$, $s\in C\}$. It refines $\mathcal U$ ($M(e)$ lies in every open set containing
$e$). It covers: points in cones and branches are in the $N_s$; a vertex outside all cones lies on an
edge outside all cones ($t\!-\!c_{t,0}$ for a node, $c_{t,k}\!-\!c_{t,k+1}$ for a comb vertex). Star
finite: the cones of distinct $s\in C$ are disjoint, the only edge outside $\mathrm{cone}(s)$ with an
endpoint in it is the one into $s$, so $N_s$ meets at most one $M(e)$; $M(e)$ meets the $M(e')$ for
the $\le 4$ edges sharing an endpoint and at most two $N_s$.

Also paracompact, Lindelöf (1a), T0, not T1. Confidence: high (the star-finite check is the point to
re-verify).

---

## 2. strongly-connected/hyperconnected + not-k-omega-1-space + (CWN | strongly CWN | hereditarily CWN | shrinking)

### 2a. shrinking — IMPOSSIBLE

**Theorem.** A nonempty strongly connected shrinking space has a point whose only neighbourhood is
the whole space; in particular it is compact, hence a $k_{\omega,1}$-space ($K_n=X$).
*Proof.* Shrinking ⇒ normal (L2) ⇒ ultraconnected (L1) ⇒ L3(d). ∎ (Hyperconnected ⇒ strongly
connected, so this covers both lines. Minimal form: strongly-connected + shrinking + not-compact.)

### 2b. CWN, strongly CWN, hereditarily CWN — SPACE: `left-ray-omega-one` ($L$: $\omega_1$, open sets the lower sets)

Recorded: hyperconnected, ultraconnected, strongly connected, not σ-compact. Its specialisation order
is total ($\overline{\{a\}}=[a,\omega_1)$), so by L4 and L3 it is hereditarily CWN, CWN and strongly CWN.
A $k_{\omega,1}$-space is σ-compact, so $L$ is not $k_{\omega,1}$. Also: not shrinking (the cover by
the proper lower sets $[0,a]$ has no shrinking, by L3(d), since no point has $X$ as only
neighbourhood), ultranormal, contractible ($0$ lies in every nonempty open set). Confidence: high.

## 3. (CWN | strongly CWN) + not-finitely-generated-homology + (strongly-connected | hyperconnected) — OPEN

*Reduction (proved).* By L2 and L1 all four combinations are equivalent to: **is there an
ultraconnected space whose singular homology is not finitely generated?** (Conversely any
ultraconnected space is CWN and strongly CWN by L3, and strongly connected; the hyperconnected variant
additionally needs hyperconnected.)

*What is proved.* (i) Ultraconnected spaces are path connected (L3(e)), so $H_0=\mathbb Z$.
(ii) *Monotone homotopy lemma:* if $f,g:K\to X$ are continuous and $g(k)\le f(k)$ for all $k$, then
$H(k,t)=f(k)$ ($t<1$), $H(k,1)=g(k)$ is a homotopy (at $(k,1)$, an open $O\ni g(k)$ contains $f(k)$,
so $f^{-1}(O)\cap g^{-1}(O)\times(1-\varepsilon,1]$ is a neighbourhood). (iii) Finite intersections of
point closures in an ultraconnected space are nonempty (induction: closed ∩ closed nonempty). Hence
if every compact $C\subseteq X$ has a point $z\le$ every point of $C$ (or more generally a continuous
finite-valued $g\le f$ exists for every singular simplex $f$), then $X$ is weakly contractible; this
covers all examples I know (e.g. iterated non-Hausdorff joins $Y\circledast Y\circledast\cdots$, whose
compact sets lie in finite stages, and spaces with a focal point or a generic point).

*Where it breaks / candidate.* Let $Y=S^1$ and $X=Y\cup\{p_F: F\subseteq Y$ finite nonempty$\}$, with
$O$ open iff $O\cap Y$ is open and $p_G\in O$ implies $G\subseteq O$ and $p_F\in O$ for all
$\emptyset\ne F\subseteq G$. This is ultraconnected ($p_{F\cup G}$ lies below everything in $F$ and
$G$) and contains $S^1$ as a subspace, but no compact-set sink exists for $C=S^1$ and the identity
loop admits no continuous $g\le\mathrm{id}$ other than itself. I could not decide whether its $H_1$
vanishes. Note continuous images of ultraconnected spaces are ultraconnected, so detecting homology by
a map to a known space would need a known ultraconnected non-acyclic target. Confidence: low.

## 4. hereditarily-CWN + strongly-connected + not-ultranormal — IMPOSSIBLE

**Theorem.** A normal strongly connected space is ultraconnected, hence ultranormal (L1, L3(c)).
HCWN ⇒ normal (L2). Minimal combination: normal + strongly-connected + not-ultranormal. Confidence high.

## 5. not-semiregular lines — SPACE: $X_1=$ `sierpinski-space` ⊔ `indiscrete-pair` ⊔ `arens-fort-space`

Facts about sums (clopen summands): a sum is (hereditarily) CWN, completely normal or shrinking iff
each summand is (a subspace of a sum is the sum of the subspaces; separate/shrink summand-wise); it is
semiregular, well-based, radial, weakly locally compact, T0 only if every summand is (all pass to clopen
subspaces); $k_1$ and $k_{\omega,1}$ pass to closed subspaces (for $F$ closed, $K\cap F$ is compact
and closed in $K$).

Summands: Sierpiński and the indiscrete pair have total specialisation, so are hereditarily CWN (L4);
recorded: Sierpiński not semiregular, completely normal, shrinking; indiscrete pair completely normal,
shrinking, not T0; Arens–Fort hereditarily CWN, completely normal, shrinking, not well-based, not
radial, not weakly locally compact, not $k_1$, not $k_{\omega,1}$.

So $X_1$ is: hereditarily CWN, completely normal, shrinking, not semiregular, not well-based, not
radial, not weakly locally compact, not $k_{\omega,1}$, not $k_1$, not T0 (so not a $d$-space).
Settles: HCWN+¬semiregular+¬well-based; HCWN+¬semiregular+¬radial; completely-normal+¬semiregular+
¬WLC; shrinking+¬semiregular+¬$k_{\omega,1}$; and line 8 not-d-space + not-k1. Confidence high.

## 6. not-countable-spread + hereditarily-CWN + (ccc | countable-pi-weight | separable) — IMPOSSIBLE

**Theorem.** If every open subspace of $X$ is CWN, then every discrete subspace $D$ gives $|D|$
pairwise disjoint nonempty open sets. Hence a ccc space all of whose open subspaces are CWN has
countable spread; separable and countable π-weight both imply ccc.
*Proof.* Choose open $U_d$ with $U_d\cap D=\{d\}$ and let $W=\bigcup_dU_d$. In $W$ the sets
$\overline{\{d\}}\cap W$ are closed and form a discrete family: a point of $W$ lies in some $U_{d_0}$,
and the open $U_{d_0}$ meets $\overline{\{d\}}$ only if $d\in U_{d_0}$, i.e. $d=d_0$. CWN of $W$ gives
pairwise disjoint open $V_d\ni d$. ∎ No T1 needed. Minimal: hereditarily-CWN + ccc + not-countable-spread.
Confidence high.

## 7. extremally-disconnected + not-locally-connected + not-R0 — SPACE: $X_2=$ `sierpinski-space` ⊔ `stone-cech-naturals`

Closures in a sum are computed summand-wise, so a sum of extremally disconnected spaces (both recorded
ED) is ED. Local connectedness and R0 pass to clopen subspaces; $\beta\mathbb N$ is not locally
connected and Sierpiński is not R0 (both recorded). Also: compact, not T1. Confidence high.

## 8. Pairs

**8a. not-shrinking + strongly-CWN — SPACE: `left-ray-omega-one`** (§2b). High.

**8b. f-space + not-zero-set-f-space — SPACE: $X_F=\beta\mathbb N\cup\{r\}$.** Fix distinct free
ultrafilters $p,q\in\beta\mathbb N$ and $E\subseteq\mathbb N$ with $E\in p$, $\mathbb N\setminus E\in q$.
$O\subseteq X_F$ is open iff $O\cap\beta\mathbb N$ is open and ($p\in O$ or $q\in O$) ⇒ $r\in O$.
So $r$ is an open point and $p,q\le r$; every continuous $h$ has $h(p)=h(r)=h(q)$, and $h|_{\beta\mathbb N}$
is continuous.
*Not zero-set F:* $E=\mathrm{coz}(f)$ and $\mathbb N\setminus E=\mathrm{coz}(g)$ for $f=1/(n+1)$ on $E$,
$0$ elsewhere (extended to $\beta\mathbb N$, value $0$ at free ultrafilters; $f(r)=0$; continuous since
any open set containing $0$'s preimage contains $p,q,r$). If zero sets $Z_1\supseteq E$,
$Z_2\supseteq\mathbb N\setminus E$ were disjoint, $h=|z_1|/(|z_1|+|z_2|)$ would be continuous, $0$ on
$\overline E\ni p$ and $1$ on $\overline{\mathbb N\setminus E}\ni q$, contradicting $h(p)=h(q)$.
*F-space:* let $W_1,W_2$ be disjoint cozero sets. For a point $y\in\beta\mathbb N\setminus\{p,q\}$,
$y\in\overline{W_j}$ iff $y\in\mathrm{cl}_{\beta\mathbb N}(W_j\cap\beta\mathbb N)$, and the
$W_j\cap\beta\mathbb N$ are disjoint cozero sets of the extremally disconnected (so F-) space
$\beta\mathbb N$. $r\in\overline{W_j}$ iff $r\in W_j$. $p\in\overline{W_j}$ iff $r\in W_j$ or
$p\in\mathrm{cl}_{\beta\mathbb N}(W_j\cap\beta\mathbb N)$; if $r\in W_1$ then (as $h_1(p)=h_1(q)=h_1(r)\ne0$)
$p,q\in W_1$, so $W_1\cap\beta\mathbb N$ is a neighbourhood of $p,q$ missing $W_2$; otherwise use F
of $\beta\mathbb N$. Same for $q$. So closures are disjoint. Also: compact, T0, not T1. High.

**8c. hereditarily-realcompact + not-submetacompact — SPACE: `pol-space`.** Recorded: completely
regular, submetrizable, cardinality $\le\mathfrak c$, not submetacompact. These three properties pass
to every subspace (restrict the coarser metric), so by the recorded Lean theorem
`submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact` every subspace is
realcompact. High.

**8d. finite-cantor-bendixson-rank + not-submetacompact — SPACE: `discrete-reals-closed-extension`**
(particular point topology on $\mathbb R\cup\{p\}$; CB rank finite is recorded). Not submetacompact:
every nonempty open set contains $p$; given a θ-refinement $(\mathcal V_n)$ of $\{\{p,d\}:d\in\mathbb R\}$,
$p$ lies in only finitely many members of some $\mathcal V_n$, so $\mathcal V_n$ has finitely many nonempty
members, each inside some $\{p,d\}$, and cannot cover. (Same for `particular-point-uncountable`, whose
CB rank is 2: $p$ is isolated and the rest is discrete.) High.

**8e. spectral + not-strongly-choquet — IMPOSSIBLE.** **Theorem.** A quasi-sober space with a base of
compact open sets is strongly Choquet; spectral spaces are such.
*Proof.* Player II answers $(x_n,U_n)$ with a compact open $V_n$, $x_n\in V_n\subseteq U_n$; then
$V_0\supseteq V_1\supseteq\cdots$ are nonempty compact open. Among closed $F$ with $F\cap V_n\ne\emptyset$
for all $n$ (e.g. $X$) Zorn gives a minimal one (for a chain, $\{F\cap V_n\}$ is a chain of nonempty
closed subsets of compact $V_n$). It is irreducible: if $F=F_1\cup F_2$ with proper closed $F_i$, then
$F_1\cap V_a=\emptyset=F_2\cap V_b$ and $F\cap V_{\max(a,b)}=\emptyset$. So $F=\overline{\{x\}}$; for
each $n$ some $y\in V_n$ has $y\le x$, and $V_n$ is open, so $x\in V_n$. Thus
$x\in\bigcap V_n\subseteq\bigcap U_n$. ∎ High.

**8f. scott + not-k1-space — IMPOSSIBLE.** **Theorem.** Every space carrying the Scott topology of its
specialisation preorder is a $k_1$-space.
*Proof.* A set with a $\le$-least element $m$ is compact (an open set containing $m$ contains everything
above $m$). Let $A$ meet every compact $K$ in a $K$-closed set. Down-closed: if $y\le x\in A$, in the
compact $\{x,y\}$ the closure of $x$ contains $y$. Closed under directed sups: if $D\subseteq A$ is
directed with supremum $s$, pick $d_0\in D$; $D'=D\cap{\uparrow}d_0$ is directed with supremum $s$, and
$K=D'\cup\{s\}$ has least element $d_0$. Every open $U\ni s$ is Scott open, so meets $D'$; hence
$s\in\mathrm{cl}_K(A\cap K)=A\cap K$. A down-set closed under existing directed sups is Scott closed,
i.e. closed. ∎ High.

**8g. not-d-space + not-k1-space — SPACE: $X_1$** (§5; or just `indiscrete-pair` ⊔ `arens-fort-space`). High.

**8h. cardinality-less-than-c + not-weight-at-most-c — INDEPENDENT.**
ZFC proves: such a space exists iff $2^\kappa>\mathfrak c$ for some $\kappa<\mathfrak c$.
(⇒) $w(X)\le|\text{topology}|\le2^{|X|}$. (⇐) Take an independent family $\{A_\xi:\xi<2^\kappa\}$ of
subsets of $\kappa$ (standard: on the size-$\kappa$ set of pairs $(F,\mathcal F)$, $F\subseteq\kappa$
finite, $\mathcal F\subseteq\mathcal P(F)$, let $A_Y=\{(F,\mathcal F):Y\cap F\in\mathcal F\}$ for
$Y\subseteq\kappa$). The family $\{A_\xi\}\cup\{\kappa\setminus\bigcap_{\xi\in J}A_\xi:J$ infinite$\}$
has the finite intersection property (pick from each $J$ an index $\eta$ outside the finitely many
$\xi$'s used, and use independence with $\kappa\setminus A_\eta$). Let $\mathcal U$ be an ultrafilter
containing it. If $\mathcal U$ had a base of size $<2^\kappa$, some base element would lie inside
infinitely many $A_\xi$, i.e. inside $\bigcap_J A_\xi\notin\mathcal U$. So $\chi(\mathcal U)=2^\kappa$.
The space $\kappa\cup\{\infty\}$, points of $\kappa$ isolated and neighbourhoods of $\infty$ the sets
$\{\infty\}\cup U$, $U\in\mathcal U$, has cardinality $\kappa<\mathfrak c$ and weight
$\ge\chi(\infty)=2^\kappa>\mathfrak c$. So impossible under CH or MA (where $2^\kappa=\mathfrak c$ for
$\kappa<\mathfrak c$) and consistent when e.g. $2^{\aleph_0}=\aleph_2$, $2^{\aleph_1}=\aleph_3$
(Easton). Confidence high (the forcing statement is the standard Easton consistency).

**8i. b-space / c-space + not-open-path-components — IMPOSSIBLE.** **Theorem.** Every C-space has open
path components; B-spaces are C-spaces ($\uparrow y$ open gives $\mathrm{int}\uparrow y=\uparrow y$).
*Proof.* $\uparrow y$ is path connected: for $z\ge y$, $t\mapsto z$ ($t>0$), $0\mapsto y$ is a path
(L3(e) argument). In a C-space each $x$ has a neighbourhood $\mathrm{int}\uparrow y\subseteq\uparrow y$,
which lies in the path component of $x$. ∎ High.

---

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.

```json
[
 {"literals": {"connected": true, "strongly-paracompact": true, "lindelof": false}, "verdict": "impossible", "statement": "Every connected strongly paracompact space is Lindelöf (star-finite covers of connected spaces are countable).", "confidence": "high"},
 {"literals": {"strongly-connected": true, "paracompact": true, "hereditarily-paracompact": true, "strongly-paracompact": false, "lindelof": false, "menger": false, "markov-menger": false, "strategically-menger": false, "sigma-relatively-compact": false, "t0": true, "t1": false, "separable": false, "countable-chain-condition": false}, "verdict": "space", "statement": "Khalimsky hedgehog H_{omega_1}: aleph_1 Khalimsky rays joined at a point c whose neighbourhoods contain a tail of every ray (tails chosen independently)", "confidence": "high"},
 {"literals": {"strongly-connected": true, "strongly-paracompact": true, "paracompact": true, "lindelof": true, "menger": false, "markov-menger": false, "strategically-menger": false, "sigma-relatively-compact": false, "t0": true, "t1": false}, "verdict": "space", "statement": "Khalimsky Baire tree T_B: Khalimsky graph space of a degree-3 tree coding omega^{<omega}, with the Baire space of branches attached (branch neighbourhoods = cone above x|n plus cylinder)", "confidence": "high"},
 {"literals": {"strongly-connected": true, "shrinking": true, "compact": false}, "verdict": "impossible", "statement": "A nonempty strongly connected shrinking space has a point whose only neighbourhood is the whole space; in particular it is compact and a k_{omega,1}-space.", "confidence": "high"},
 {"literals": {"hyperconnected": true, "ultraconnected": true, "strongly-connected": true, "collectionwise-normal": true, "strongly-collectionwise-normal": true, "hereditarily-collectionwise-normal": true, "ultranormal": true, "shrinking": false, "k-omega-1-space": false, "sigma-compact": false}, "verdict": "space", "statement": "left-ray-omega-one (total specialisation order: hereditarily ultraconnected)", "confidence": "high"},
 {"literals": {"strongly-connected": true, "collectionwise-normal": true, "finitely-generated-homology": false}, "verdict": "open", "statement": "Equivalent (as are the SCWN and hyperconnected variants) to: is there an ultraconnected space with non-finitely-generated singular homology? Ultraconnected spaces are path connected; candidate: S^1 with a finite-subset completion.", "confidence": "low"},
 {"literals": {"strongly-connected": true, "normal": true, "ultranormal": false}, "verdict": "impossible", "statement": "A normal strongly connected space is ultraconnected (Urysohn needs no T1), hence ultranormal.", "confidence": "high"},
 {"literals": {"hereditarily-collectionwise-normal": true, "completely-normal": true, "shrinking": true, "semiregular": false, "well-based": false, "radial": false, "weakly-locally-compact": false, "k-omega-1-space": false, "k1-space": false, "t0": false, "d-space": false}, "verdict": "space", "statement": "sierpinski-space + indiscrete-pair + arens-fort-space (disjoint sum)", "confidence": "high"},
 {"literals": {"hereditarily-collectionwise-normal": true, "countable-chain-condition": true, "countable-spread": false}, "verdict": "impossible", "statement": "If every open subspace is collectionwise normal, each discrete subspace D yields |D| disjoint nonempty open sets; so ccc (hence separable or countable pi-weight) gives countable spread.", "confidence": "high"},
 {"literals": {"extremally-disconnected": true, "locally-connected": false, "r0": false, "compact": true, "t1": false}, "verdict": "space", "statement": "sierpinski-space + stone-cech-naturals (disjoint sum)", "confidence": "high"},
 {"literals": {"f-space": true, "zero-set-f-space": false, "compact": true, "t0": true, "t1": false}, "verdict": "space", "statement": "beta N with an added open point r lying in every neighbourhood of two free ultrafilters p, q", "confidence": "high"},
 {"literals": {"hereditarily-realcompact": true, "submetacompact": false}, "verdict": "space", "statement": "pol-space (subspaces are completely regular, submetrizable, of size <= c, hence realcompact by the recorded theorem)", "confidence": "high"},
 {"literals": {"finite-cantor-bendixson-rank": true, "submetacompact": false}, "verdict": "space", "statement": "discrete-reals-closed-extension (particular point topology on an uncountable set)", "confidence": "high"},
 {"literals": {"quasi-sober": true, "compact-open-basis": true, "strongly-choquet": false}, "verdict": "impossible", "statement": "A quasi-sober space with a base of compact open sets is strongly Choquet (so every spectral space is).", "confidence": "high"},
 {"literals": {"scott": true, "k1-space": false}, "verdict": "impossible", "statement": "Every space with the Scott topology of its specialisation preorder is a k1-space.", "confidence": "high"},
 {"literals": {"cardinality-less-than-c": true, "weight-at-most-c": false}, "verdict": "independent", "statement": "ZFC: such a space exists iff 2^kappa > c for some kappa < c (ultrafilter of character 2^kappa); impossible under CH or MA, consistent by Easton.", "confidence": "high"},
 {"literals": {"c-space": true, "open-path-components": false}, "verdict": "impossible", "statement": "In a C-space each point has a neighbourhood inside a path-connected principal upper set, so path components are open (B-spaces are C-spaces).", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
