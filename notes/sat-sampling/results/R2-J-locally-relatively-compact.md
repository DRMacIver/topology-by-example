# Round 2, cluster J: locally relatively compact

Convention: "LRC" means locally relatively compact as on its page: every point lies in an open set
whose closure is compact. No separation axiom is assumed anywhere unless stated.

Summary of underlying facts.

- **Theorem A.** An LRC Lindelöf space is hemicompact, σ-compact, σ-locally compact and strongly
  paracompact (so paracompact, countably paracompact, metacompact and countably metacompact). Every
  "covering/countability" third in lines 1–3 (hemicompact, $k_{\omega,1}$, σ-compact, σ-locally
  compact, σ-relatively compact, Menger, (2-)Markov/strategically Menger, Rothberger,
  strategically/Markov Rothberger, countable, countably infinite) implies Lindelöf, so all of those
  combinations are impossible.
- **Space E** (an open subspace of $\beta D$ mapping perfectly onto the diagonal sequence line): LRC,
  Hausdorff, extremally disconnected, no nontrivial convergent sequences, not countably metacompact.
  Settles the ED / basically disconnected / F-space thirds of line 1 and the ED / no-convergent-sequence
  thirds of line 3.
- **Space Y₁** = diagonal sequence line × closed extension of $\mathbb Q$: LRC, not countably
  metacompact, not core-compact, not pseudocompact. Settles the not-core-compact thirds of lines 1, 2
  and all of line 7.
- **Space KL** = the Khalimsky topology on $\omega_1$ (the open subspace $\omega_1$ of the recorded
  `khalimsky-omega-one`): LRC, strongly connected, not R₀, countably compact, not Lindelöf. Settles
  lines 4 and 5.
- **Space M** = cofinite naturals × uncountable discrete: LRC, meagre, not Lindelöf. Settles line 6.
- **Space P⁺** = countable particular point space ⊔ one point: countable, hemicompact,
  σ-locally compact, not connected, not countably metacompact. Settles lines 8 and 9.
- **Open:** LRC + not countably metacompact + cardinality $<\mathfrak c$. ZFC proves such a space is
  uncountable, so the combination is impossible under CH; no example of size $<\mathfrak c$ found.

## Preliminaries

**(P1) Ishikawa's characterisation, no separation axioms.** $X$ is countably metacompact iff for every
decreasing sequence of closed sets $F_0 \supseteq F_1 \supseteq \dots$ with $\bigcap F_n=\emptyset$
there are open $G_n \supseteq F_n$ with $\bigcap G_n = \emptyset$.

*⇒.* $U_n = X\setminus F_n$ is an increasing open cover; let $\mathcal V$ be a point-finite open
refinement. For $V\in\mathcal V$ let $n(V)=\min\{n : V\subseteq U_n\}$ and
$G_k=\bigcup\{V : n(V)>k\}$. If $x\in F_k$ and $x\in V\in\mathcal V$, then $x\in U_{n(V)}$ and
$x\notin U_k$, so $n(V)>k$ (the $U_n$ increase); hence $F_k\subseteq G_k$. A point $x$ lies in finitely
many $V$; with $N$ the largest of their $n(V)$, $x\notin G_N$. So $\bigcap G_k=\emptyset$.
*⇐.* Given a countable open cover $(W_n)$, put $U_n=W_0\cup\dots\cup W_n$, $F_n=X\setminus U_n$,
choose $G_n$ as in the condition, $G_{-1}=X$, and $V_{n,k}=U_n\cap G_{n-1}\cap W_k$ ($k\le n$). If $n$
is least with $x\in U_n$ then $x\in F_{n-1}\subseteq G_{n-1}$, so the $V_{n,k}$ cover; $x\notin G_m$
for some $m$, so $x$ lies only in $V_{n,k}$ with $n\le m$: point finite, and it refines $(W_n)$.

**(P2) Closed images.** If $f:E\to X$ is a closed continuous surjection and $X$ is not countably
metacompact, neither is $E$. Take $F_n$ in $X$ witnessing (P1); the $f^{-1}F_n$ are closed,
decreasing, with empty intersection. If open $G_n\supseteq f^{-1}F_n$ had $\bigcap G_n=\emptyset$, put
$H_n=X\setminus f(E\setminus G_n)$: open (f closed), $H_n\supseteq F_n$, and $x\in\bigcap H_n$ would
give $f^{-1}(x)\subseteq\bigcap G_n=\emptyset$, impossible as $f$ is onto. So $\bigcap H_n=\emptyset$,
contradicting the choice of $F_n$.

**(P3) Products with a compact factor.** Let $K$ be compact and nonempty.
(a) If $X$ is LRC, so is $X\times K$: for $x\in U$ open with $\overline U$ compact,
$\overline{U\times K}=\overline U\times K$ is compact (a product of two compact spaces is compact, by
the tube lemma, with no separation axiom).
(b) If $X$ is not countably metacompact, neither is $X\times K$: given $F_n$ for $X$ as in (P1), the
sets $F_n\times K$ are closed, decreasing, with empty intersection; if open $G_n\supseteq F_n\times K$
had empty intersection, then $H_n=\{x : \{x\}\times K\subseteq G_n\}$ is open by the tube lemma,
contains $F_n$, and $\bigcap H_n=\emptyset$ since $K\ne\emptyset$. Contradiction.
(c) If $K$ is not core-compact and $X\ne\emptyset$, then $X\times K$ is not core-compact: open
continuous surjections preserve core-compactness. Indeed let $p:Z\to K$ be one, $k\in U\subseteq K$
open, $z\in p^{-1}(k)$; core-compactness of $Z$ gives open $W\ni z$ with $W\ll p^{-1}(U)$; then
$V=p(W)$ is open, $k\in V\subseteq U$, and $V\ll U$: an open cover $(U_i)$ of $U$ gives the open cover
$(p^{-1}U_i)$ of $p^{-1}U$, finitely many of which cover $W$, so the corresponding $U_i$ cover $V$.
Apply this to the projection $X\times K\to K$.

## Theorem A: LRC + Lindelöf ⇒ strongly paracompact and hemicompact

Let $X$ be LRC and Lindelöf.

1. Every compact $C\subseteq X$ lies in an open $G$ with $\overline G$ compact: cover $C$ by finitely
   many open sets with compact closure; the closure of their union is the union of their closures.
2. Cover $X$ by open sets with compact closure and take a countable subcover $U_1,U_2,\dots$. Put
   $G_1=U_1$ and, by 1, choose open $G_{n+1}\supseteq \overline{G_n}\cup\overline{U_{n+1}}$ with compact
   closure. Then $\overline{G_n}\subseteq G_{n+1}$, every $\overline{G_n}$ is compact and
   $X=\bigcup G_n$. Put $G_0=G_{-1}=\emptyset$.
3. *Hemicompact, σ-compact, σ-locally compact.* A compact set is covered by the increasing open sets
   $G_n$, so lies in some $G_n\subseteq\overline{G_n}$; thus $(\overline{G_n})$ witnesses
   hemicompactness. σ-local compactness is σ-compact + weakly locally compact, and LRC implies weakly
   locally compact.
4. *Strongly paracompact.* Let $\mathcal U$ be an open cover. Put
   $A_n=\overline{G_n}\setminus G_{n-1}$ (closed, inside the compact $\overline{G_n}$, so compact) and
   $O_n=G_{n+1}\setminus\overline{G_{n-2}}$ (open). Then $A_n\subseteq O_n$ (as
   $\overline{G_n}\subseteq G_{n+1}$ and $\overline{G_{n-2}}\subseteq G_{n-1}$), and the $A_n$ cover
   $X$ (for $x$ take $n$ least with $x\in\overline{G_n}$; then $x\notin G_{n-1}$). Cover each $A_n$ by
   finitely many $U\cap O_n$, $U\in\mathcal U$. The resulting family $\mathcal V$ is an open
   refinement of $\mathcal U$ covering $X$. If $k\ge n+3$ then $O_n\subseteq G_{n+1}\subseteq
   \overline{G_{k-2}}$, which $O_k$ misses; so each member of $\mathcal V$ inside $O_n$ meets only
   members inside $O_{n-2},\dots,O_{n+2}$, finitely many: $\mathcal V$ is star finite. It is also
   locally finite ($G_m$ meets only the $O_n$ with $n\le m+1$), hence point finite.

So $X$ is strongly paracompact, paracompact, countably paracompact, metacompact and countably
metacompact. $\blacksquare$

**Which thirds imply Lindelöf.** σ-relatively compact: if $X=\bigcup A_n$ with each $A_n$ covered by
finitely many members of any open cover, the union of those finite families is a countable subcover.
Hemicompact, $k_{\omega,1}$ (union of countably many compacta), σ-compact, σ-locally compact (σ-compact
by definition), countable and countably infinite all give countably many compact sets covering $X$.
Rothberger ⇒ Menger; any of Markov Menger, 2-Markov Menger, strategically Menger (a winning strategy
of the second player wins in particular against every fixed sequence of covers) ⇒ Menger; Markov
Rothberger and strategically Rothberger ⇒ Rothberger; Menger ⇒ Lindelöf (play the same cover every
turn). So:

- **Line 1**, thirds hemicompact, $k_{\omega,1}$, Markov Menger, 2-Markov Menger, Markov Rothberger,
  countable, countably infinite: **impossible** (minimal: LRC + Lindelöf + not countably metacompact).
- **Line 2**, thirds hemicompact, $k_{\omega,1}$, σ-compact, σ-locally compact, σ-relatively compact,
  Menger, Markov Menger, strategically Menger, Rothberger, strategically Rothberger: **impossible**
  (minimal: LRC + Lindelöf + not metacompact).
- **Line 3**, thirds hemicompact, $k_{\omega,1}$, σ-locally compact, with any of not paracompact / not
  strongly paracompact / not countably paracompact: **impossible** (minimal: LRC + Lindelöf + the
  negation).

Remark: the hypothesis LRC cannot be weakened to weakly locally compact here; the countable
particular point space (below) is weakly locally compact, countable and not countably metacompact.

## Space E: an extremally disconnected LRC space that is not countably metacompact

Let $X$ be the recorded **diagonal sequence line** (ZFC). Its topology refines that of $\mathbb R$, so it
is Hausdorff, and it is recorded as locally compact and not countably metacompact. Let $\alpha X$ be its
one-point compactification (compact Hausdorff, $X$ open in it; if $X$ were compact it would be
countably metacompact). Let $D$ be the set $X$ with the discrete topology and
$\varphi:\beta D\to\alpha X$ the continuous extension of the identity $D\to X\subseteq\alpha X$. Its
image is compact and contains the dense set $X$, so $\varphi$ is onto. Put
$E=\varphi^{-1}(X)$, an open subspace of $\beta D$.

- *LRC (indeed locally compact Hausdorff).* $E$ is open in the compact Hausdorff (hence regular)
  space $\beta D$: each $e\in E$ has an open $V\ni e$ with $\overline V^{\beta D}\subseteq E$, and that
  closure is compact and equals the closure of $V$ in $E$.
- *Extremally disconnected.* In $\beta D$: if $U,V$ are disjoint open sets, then $A=U\cap D$ and
  $B=V\cap D$ are disjoint, $\overline U=\overline A$ and $\overline V=\overline B$ (D dense, $U,V$
  open), and the indicator of $A$ on $D$ extends to a continuous $g:\beta D\to[0,1]$ equal to $1$ on
  $\overline A$ and $0$ on $\overline B$; so the closures are disjoint. An open subspace of an
  extremally disconnected space is extremally disconnected (disjoint open sets of $E$ are open in
  $\beta D$, and closures in $E$ are traces of closures in $\beta D$).
- *Basically disconnected and F-space.* Cozero sets are open; in an extremally disconnected space the
  closure of an open set is open, and disjoint open sets have disjoint closures.
- *No nontrivial convergent sequence* (any extremally disconnected Hausdorff space). Suppose
  $x_n\to x$ injectively, w.l.o.g. $x_n\ne x$. Recursively choose $n_1<n_2<\dots$ and open
  $A_k\ni x_{n_k}$, $B_k\ni x$ with $A_k\cap B_k=\emptyset$ and $A_{k+1},B_{k+1}\subseteq B_k$
  (possible: all but finitely many $x_n$ lie in $B_k$; separate one of them from $x$ inside $B_k$).
  The $A_k$ are pairwise disjoint, so $U=\bigcup A_{2k}$ and $V=\bigcup A_{2k+1}$ are disjoint open
  sets, and $x$ lies in the closure of both, as a limit of $(x_{n_{2k}})$ and of $(x_{n_{2k+1}})$.
  Contradiction.
- *Not countably metacompact.* $\varphi|_E:E\to X$ is continuous, onto, and closed: a closed subset of
  $E$ is $C\cap E$ with $C$ closed in $\beta D$, and $\varphi(C\cap\varphi^{-1}X)=\varphi(C)\cap X$ is
  closed in $X$ because $\varphi(C)$ is compact in the Hausdorff $\alpha X$. Apply (P2).

Consequently $E$ is also not metacompact, not countably paracompact, not paracompact, not strongly
paracompact, not Lindelöf (Theorem A). Other easy values: Hausdorff, zero-dimensional (clopen base,
inherited from $\beta D$), locally compact, core-compact, not pseudocompact ($\varphi|_E$ composed with
the continuous identity $X\to\mathbb R$ is unbounded, since $X=\mathbb R$ as a set), cardinality at
least $\mathfrak c$.

Settles:
- **Line 1**, thirds basically disconnected, extremally disconnected, F-space: **space E**.
- **Line 3**, thirds extremally disconnected and not-has-nontrivial-convergent-sequence, for each of not
  paracompact, not strongly paracompact, not countably paracompact (countably paracompact ⇒ countably
  metacompact, paracompact ⇒ countably paracompact, strongly paracompact ⇒ paracompact): **space E**.

(For the not-paracompact and not-strongly-paracompact versions the simpler $\beta\mathbb N\setminus\{p\}$,
$p\in\mathbb N^*$, also works: open in $\beta\mathbb N$, so LRC and extremally disconnected; countably
compact, because every infinite subset of $\mathbb N$ has $2^{\mathfrak c}$ accumulation points in
$\beta\mathbb N$; and a countably compact paracompact space is compact, which it is not.)

## Space Y₁: diagonal sequence line × closed extension of the rationals

Let $Q^*=\mathbb Q\cup\{\infty\}$ be the recorded `rationals-closed-extension` (open sets: open sets of
$\mathbb Q$, and $Q^*$). It is compact (a cover must contain the only open set containing $\infty$,
which is $Q^*$). It is not core-compact: take $x\in U=\mathbb Q$ and any open $V\ni x$, $V\subseteq\mathbb Q$;
$V$ contains $(a,b)\cap\mathbb Q$ for some $a<b$; pick an irrational $r\in(a,b)$; the open sets
$W_k=\{q\in\mathbb Q:|q-r|>1/k\}$ increase with union $\mathbb Q$, but no $W_k$ contains $V$. So
$V\not\ll U$. Hence it is also not locally compact (locally compact ⇒ core-compact).

$Y_1=X\times Q^*$ with $X$ the diagonal sequence line:
- LRC by (P3a), hence weakly locally compact;
- not countably metacompact by (P3b) (so not metacompact, not countably paracompact, not paracompact,
  not strongly paracompact);
- not core-compact by (P3c), hence not locally compact;
- not pseudocompact: $(x,k)\mapsto x$ is continuous into $\mathbb R$ (the topology of $X$ refines the
  usual one) and unbounded;
- not T₁ ($\infty$ is in the closure of every point of $Q^*$), not Lindelöf (Theorem A).

Settles:
- **Line 1**, third not core-compact: **space Y₁**.
- **Line 2**, third not core-compact: **space Y₁**.
- **Line 7**, all four combinations ({not core-compact or not locally compact} + not pseudocompact +
  {LRC or weakly locally compact}): **space Y₁**. (A smaller witness for line 7 alone:
  $Q^*\sqcup\mathbb N$, the sum with a countable discrete space, which is LRC, not core-compact and
  carries the unbounded function equal to $n$ on $n\in\mathbb N$ and $0$ on $Q^*$.)

## Space KL: the Khalimsky topology on $\omega_1$

Let KL be the subspace $\omega_1$ of the recorded `khalimsky-omega-one` (topology on $\omega_1+1$); it
is open since $\{\omega_1\}$ is closed. Explicitly: odd ordinals are isolated; an even successor
$\alpha=\beta+1$ has least neighbourhood $\{\beta,\alpha,\alpha+1\}$; $0$ has least neighbourhood
$\{0,1\}$; a limit $\lambda$ has basic neighbourhoods $(\beta,\lambda+1]$, $\beta<\lambda$.

- *Coarser than the order topology* of $\omega_1$: every basic set above is an order-open interval.
  Hence closed bounded intervals $[\gamma,\delta]$ are compact in KL, and KL is countably compact
  (both properties pass to coarser topologies from the ordinal space).
- *LRC.* The closure of a basic neighbourhood $B$ of a point is contained in a bounded interval: a
  point $\delta$ above $\sup B+1$ has a neighbourhood ($\{\delta\}$, $\{\delta-1,\delta,\delta+1\}$
  with $\delta-1>\sup B$, or $(\sup B+1,\delta+1]$) missing $B$, and similarly below $\min B$. So
  $\overline B$ is a closed subset of a compact interval, hence compact.
- *Strongly connected.* Let $f:\mathrm{KL}\to\mathbb R$ be continuous. If $y$ is in the closure of
  $\{x\}$ then $f(y)=f(x)$ ($f(y)\in\overline{\{f(x)\}}$). We show $f(\alpha)=f(0)$ by induction.
  Successor step: if $\alpha$ is even, $\alpha\in\overline{\{\alpha+1\}}$ (every neighbourhood of
  $\alpha$ contains $\alpha+1$); if $\alpha$ is odd, $\alpha+1$ is an even successor and
  $\alpha+1\in\overline{\{\alpha\}}$; either way $f(\alpha+1)=f(\alpha)$. Limit step: if $f=c$ below
  $\lambda$ and $f(\lambda)\ne c$, then $f^{-1}(\mathbb R\setminus\{c\})$ is an open set containing
  $\lambda$ and no point below $\lambda$, but every neighbourhood of $\lambda$ contains points below
  it. So $f$ is constant.
- *Not R₀.* $0\in\overline{\{1\}}$ but $\{1\}$ is open, so $1\notin\overline{\{0\}}$.
- *Not Lindelöf.* Initial segments $[0,\alpha)$ with $\alpha$ a limit are open (each point below
  $\alpha$ has a basic neighbourhood below $\alpha$), and the cover by them has no countable subcover.
  Hence not Menger, not Markov Menger, not σ-compact, not σ-locally compact, not hemicompact, and not
  σ-relatively compact (each $A_n$ would lie in finitely many initial segments, so be bounded).

Other values: weakly locally compact, countably compact (so countably metacompact, countably
paracompact, pseudocompact), first countable, T₀, not T₁, scattered, connected.

Settles:
- **Line 4** (LRC + strongly connected + each of the seven negations): **space KL**.
- **Line 5** (LRC + not R₀ + each of the seven): **space KL**.

## Space M: cofinite naturals × uncountable discrete

$M=\mathbb N_{\mathrm{cof}}\times D$, $D$ discrete of size $\aleph_1$ (a topological sum of $\aleph_1$
copies of the recorded `cofinite-naturals`).
- *LRC* (indeed locally compact): each summand is clopen and compact, and every subset of
  $\mathbb N_{\mathrm{cof}}$ is compact.
- *Not of second category.* $N_k=\{k\}\times D$ is closed (closed in each summand) and has empty
  interior (a nonempty open subset of a summand is cofinite, hence infinite). $M=\bigcup_k N_k$.
- *Not Lindelöf* (the cover by the summands), so not Menger, not σ-compact, not σ-locally compact, not
  hemicompact.

Other values: T₁, not T₂, paracompact and strongly paracompact (a sum of compact spaces: refine each
cover summand by summand by a finite subcover).

Settles **line 6** (all five thirds): **space M**.

## Space P⁺: countable particular point space plus an isolated point

Let $P=\{p\}\cup\{y_n:n\in\mathbb N\}$ with the particular point topology (recorded
`particular-point-countable`: open sets are $\emptyset$ and the sets containing $p$), and
$P^+=P\sqcup\{q\}$.
- *Not countably metacompact.* $F_n=\{y_k:k\ge n\}$ is closed in $P$ (its complement contains $p$),
  the $F_n$ decrease with empty intersection, and every open set containing $F_n$ contains $p$; so no
  open $G_n\supseteq F_n$ have empty intersection. By (P1) $P$ is not countably metacompact, and
  neither is $P^+$ (the $F_n$ are closed in $P^+$ too, and open sets of $P^+$ containing them contain
  $p$). Hence not metacompact.
- *Compact subsets are finite*: an infinite $K\subseteq P^+$ has the open cover by the traces of
  $\{p,y_n\}$, $\{p\}$ and $\{q\}$, each containing at most one $y_n$. So $P^+$ is hemicompact
  ($K_n$ = the first $n$ points of an enumeration), σ-compact, and weakly locally compact
  ($\{p,y_n\}$, $\{p\}$, $\{q\}$ are finite open neighbourhoods), hence σ-locally compact. Countable,
  countably infinite.
- *Not connected, not path connected, not σ-connected, not strongly connected*: $\{q\}$ is clopen, so
  $P^+$ is a partition into two nonempty closed sets and the indicator of $\{q\}$ is a nonconstant
  continuous real function.
- Not LRC (the closure of any open set containing $y_n$ contains $\overline{\{p\}}=P$, which is not
  compact), as Theorem A demands.

Settles **line 8** (all ten combinations) and **line 9** (all six): **space P⁺**.

## Line 1, third cardinality $<\mathfrak c$: open (impossible under CH)

ZFC proves: an LRC space that is not countably metacompact is not Lindelöf (Theorem A), so it is
uncountable, of size at least $\aleph_1$. Under CH, $|X|<\mathfrak c$ means $X$ countable, so the
combination LRC + not countably metacompact + cardinality $<\mathfrak c$ is **impossible under CH**.
Whether it is consistent (an LRC, not countably metacompact space of size $<\mathfrak c$, e.g. of size
$\aleph_1$ under ¬CH) is not settled here. The witnesses above (E, Y₁, the diagonal sequence line) all
have size at least $\mathfrak c$.

What was tried. A useful necessary condition: if $X$ is LRC and $F_n$ are closed, decreasing, with
empty intersection, then every point has an open neighbourhood $U$ with $\overline U$ meeting only
finitely many $F_n$ (the traces $\overline U\cap F_n$ are closed in the compact $\overline U$ with
empty intersection). Also the closure of a point is compact, so the kernel trick of the particular
point space ($p\in\overline{\{p\}}\cap F_n$ for all $n$) is unavailable. A size-$\aleph_1$ attempt on
$\omega_1$ with levels on disjoint stationary sets (Fodor forces every open $G_n\supseteq F_n$ to
contain a tail of the low levels, so $\bigcap G_n\ne\emptyset$) fails LRC: the club of ordinals that
are limits of every level puts points of unboundedly many levels into the closure of every
neighbourhood, contradicting the condition above; making neighbourhoods use only the next level
restores compactness but loses the Fodor argument (it becomes a ladder-system space, whose failure of
countable metacompactness needs a guessing principle). Consistent examples of size $\aleph_1$ would
follow from a locally compact Dowker-type space of size $\aleph_1$ in a model of ¬CH (for instance from
♣-type principles consistent with ¬CH), but no such statement is proved here.

```json
[
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "countably-metacompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space is strongly paracompact, hence countably metacompact (exhaustion by open sets with compact closures).", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "metacompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space has a star-finite (so point-finite) open refinement of every open cover.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "paracompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space is paracompact.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "strongly-paracompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space is strongly paracompact.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "countably-paracompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space is countably paracompact.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "lindelof": true, "hemicompact": false}, "verdict": "impossible", "statement": "An LRC Lindelof space is hemicompact (and sigma-locally compact).", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "t2": true, "locally-compact": true, "core-compact": true, "extremally-disconnected": true, "basically-disconnected": true, "f-space": true, "has-nontrivial-convergent-sequence": false, "countably-metacompact": false, "metacompact": false, "countably-paracompact": false, "paracompact": false, "strongly-paracompact": false, "lindelof": false, "pseudocompact": false, "zero-dimensional": true, "cardinality-less-than-c": false}, "verdict": "space", "statement": "Space E: the preimage of the diagonal sequence line under the extension beta D -> one-point compactification (open in beta D, perfect onto the line).", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "weakly-locally-compact": true, "countably-metacompact": false, "metacompact": false, "countably-paracompact": false, "paracompact": false, "core-compact": false, "locally-compact": false, "pseudocompact": false, "t1": false, "lindelof": false}, "verdict": "space", "statement": "Space Y1: diagonal sequence line x closed extension of the rationals.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "weakly-locally-compact": true, "strongly-connected": true, "r0": false, "t0": true, "t1": false, "lindelof": false, "menger": false, "markov-menger": false, "sigma-compact": false, "sigma-locally-compact": false, "sigma-relatively-compact": false, "hemicompact": false, "countably-compact": true, "countably-metacompact": true, "pseudocompact": true, "first-countable": true, "scattered": true, "connected": true}, "verdict": "space", "statement": "Space KL: the Khalimsky topology on omega_1 (open subspace omega_1 of khalimsky-omega-one).", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "locally-compact": true, "second-category": false, "lindelof": false, "menger": false, "sigma-compact": false, "sigma-locally-compact": false, "hemicompact": false, "t1": true, "t2": false, "paracompact": true, "strongly-paracompact": true}, "verdict": "space", "statement": "Space M: cofinite naturals x discrete space of size aleph_1.", "confidence": "high"},
  {"literals": {"countable": true, "countably-infinite": true, "hemicompact": true, "sigma-compact": true, "sigma-locally-compact": true, "weakly-locally-compact": true, "connected": false, "path-connected": false, "sigma-connected": false, "strongly-connected": false, "countably-metacompact": false, "metacompact": false, "locally-relatively-compact": false}, "verdict": "space", "statement": "Space P+: countable particular point space plus an isolated point.", "confidence": "high"},
  {"literals": {"locally-relatively-compact": true, "countably-metacompact": false, "cardinality-less-than-c": true}, "verdict": "open", "statement": "Impossible under CH (such a space is uncountable by Theorem A); no example of size < c found.", "confidence": "medium"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
