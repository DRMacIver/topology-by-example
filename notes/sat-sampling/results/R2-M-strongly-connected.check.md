# Referee report on R2-M-strongly-connected.md

Checked against the definitions in `content/properties/` (strongly-connected, ultraconnected,
hyperconnected, shrinking, strongly-paracompact, strongly-collectionwise-normal, collectionwise-normal,
normal, paracompact, lindelof, menger and the game variants, sigma-relatively-compact, k1-space,
k-omega-1-space, scott, c-space, b-space, quasi-sober, sober, compact-open-basis, strongly-choquet,
f-space, zero-set-f-space, submetacompact, finite-cantor-bendixson-rank, cardinality-less-than-c,
weight-at-most-c, and the others named in the JSON). The Lean form of strong paracompactness
(`Theorems/Refinements.lean`) requires the star-finite refinement to be an open *cover*, as used in
the file. Recorded space values were read with `python -m topology_by_example.content space <id>`.

Specialisation convention: $x\le y$ iff $x\in\overline{\{y\}}$ iff every open set containing $x$
contains $y$ (as on the d-space page), so open sets are up-sets. Consistent throughout the file.

## Lemmas (§0)

- **L1.** Urysohn's lemma uses only the form "closed $A\subseteq$ open $W$ gives open $U$ with
  $A\subseteq U\subseteq\overline U\subseteq W$" of normality (second paragraph of the normal page),
  no T1. Correct. Converse direction correct.
- **L2.** All four parts correct. Shrinking: the cover $\{X\setminus A,X\setminus B\}$ is a cover since
  $A\cap B=\emptyset$; if the two sets coincide the cover is $\{X\}$ and the statement is trivial.
  Strongly CWN part: correct (using the page's description of diagonal neighbourhoods).
- **L3.** (a) for an indexed discrete family, two members with a common point would give a point
  every neighbourhood of which meets two members; so members are pairwise disjoint, at most one is
  nonempty. (b), (c), (d), (e) correct. In (d), the conclusion "some point has $X$ as its only
  neighbourhood" follows because the proper open sets cannot form a cover (a cover must contain $X$).
- **L4.** Correct: the specialisation preorder of a subspace is the restriction, and nested point
  closures give that two nonempty relatively closed sets meet.
- **L5.** Correct: chain classes of a star-finite cover by nonempty open sets have open, pairwise
  disjoint unions covering $X$, so connectedness leaves one class; each class is a countable union of
  finite "balls".

Small-space tests: indiscrete spaces and the excluded point topology are ultraconnected, compact,
shrinking, consistent with L3; uncountable particular point spaces are strongly connected but not
normal, hence not shrinking, not CWN (recorded: `particular-point-uncountable` normal false), so they
do not challenge L1/L2/§2a.

## Claim 0: connected + strongly paracompact ⇒ Lindelöf — confirmed

From L5. Tests: indiscrete spaces (Lindelöf). Uncountable particular point space: connected and not
Lindelöf; it is indeed not strongly paracompact (in any open refinement of $\{\{p,x\}\}$ every member
contains $p$, so every member meets all the infinitely many others). Empty space trivial. ZFC.

## Claim 1: Khalimsky hedgehog $H_{\omega_1}$ — confirmed

Well defined: the family is closed under unions (a union containing $c$ has a member containing $c$
and hence some $T_g$) and finite intersections ($T_g\cap T_h=T_{\max(g,h)}$). $N_g$ open for odd-valued
$g$ (Khalimsky tails $[k,\infty)$ are open iff $k$ is odd), and they form a base at $c$ (replace $g$
by $g$ or $g+1$). $M(x)$ is open (misses $c$) and lies in every open set containing $x$.

- Strongly connected: consecutive spine points are comparable so $f$ is constant $a_i$ on $S_i$; the
  preimage of $(f(c)-\varepsilon,f(c)+\varepsilon)$ contains some $T_g$, which meets every spine. Correct.
- Paracompact: $\mathcal R$ covers, refines; at $c$ the neighbourhood $N_{g+2}$ misses every $M(x)$ with
  $x<g(i)$ since $M(x)\subseteq[0,g(i)]$; at spine points finitely many. Correct, no separation axiom used.
- Hereditarily paracompact: both cases correct (for $c\in Y$ the sets $N_g\cap Y$ form a base at $c$
  in $Y$).
- Not Lindelöf: $0\in S_i$ lies only in $M(0)\subseteq S_i$ (not in $N_1$, not in $M(1)=\{1\}$, not in
  $M(2)=\{1,2,3\}$). Correct; hence (file's chain, checked: Menger ⇒ Lindelöf via a constant sequence of
  covers; Markov ⇒ strategic; strategic ⇒ Menger since player I can play a bad sequence;
  σ-relatively compact ⇒ Markov Menger by covering $A_n$ on turn $n$) all five fail.
- Not strongly paracompact: connected + not Lindelöf, by claim 0.
- T0 (spine points separated by Khalimsky opens, $c$ by $M(x)\not\ni c$); not T1 ($0\in\overline{\{1\}}$);
  the $\aleph_1$ open points $1\in S_i$ are pairwise disjoint open sets and every dense set contains
  them: not ccc, not separable.

All values verified. ZFC.

## Claim 2: Khalimsky Baire tree $T_B$ — confirmed

Scrutinised as requested.

*Graph.* Node $t$ has neighbours $c_{t,0}$ and (if $t=t'^\frown k$) $c_{t',k}$; comb vertex $c_{t,k}$
has neighbours $c_{t,k-1}$ (or $t$ if $k=0$), $c_{t,k+1}$, $t^\frown k$. Degree $\le3$; each vertex
other than the root $\emptyset$ has a unique parent edge, so $G$ is a tree. The only edge with exactly
one endpoint in $\mathrm{cone}(s)$ is the parent edge $c_{s',k}\!-\!s$ of $s$ (for $s=s'^\frown k$;
none for $s=\emptyset$): every edge at a node $t\supsetneq s$ or at a comb vertex $c_{t,k}$, $t\supseteq s$,
has both endpoints in the cone, and the edge $t\!-\!c_{t,0}$ at $t=s$ too.

*Topology.* Well defined (intersections take the larger $n$, using
$N_{x|m}\subseteq N_{x|n}$ for $m\ge n$); $\{v\}$, $M(e)$ and $N_s$ open.

*Strongly connected.* $e\le v$ for each endpoint $v$, $G$ connected, so $f$ is constant on vertices and
edges; each branch $x$ lies in the closure of $\{x|m:m\ge n\}$, so $f(x)$ is the same constant. Correct.

*Strongly paracompact (the star-finiteness check).* $S$ is closed under extension, meets every branch;
$C$ (minimal elements) is an antichain met by every branch. $\mathcal R$ refines $\mathcal U$ and
consists of open sets. Cover: branches and cone points lie in some $N_s$ (a branch $x$ in
$N_{x|m}$, $x|m\in C$); an edge in no cone is in its own $M(e)$; a node $t$ in no cone lies on
$t\!-\!c_{t,0}$, which is in no cone (an edge is in $\mathrm{cone}(s)$ only if both endpoints are);
a comb vertex $c_{t,k}$ in no cone has $t$ in no cone, and lies on $c_{t,k}\!-\!c_{t,k+1}$, in no cone.
Star-finite: for $s\ne s'$ in $C$, incomparable, the cones (vertices and edges) are disjoint and
$[s]\cap[s']=\emptyset$, so the $N_s$ are pairwise disjoint. $N_s\cap M(e)\ne\emptyset$ with $e$ in no
cone happens only if an endpoint of $e$ lies in $\mathrm{cone}(s)$, i.e. $e$ is the parent edge of $s$
(note this edge is in no cone: if both endpoints were in $\mathrm{cone}(s')$ then $s\supseteq s'$, so
$s'=s$, but the parent vertex is not in $\mathrm{cone}(s)$). So each $N_s$ meets at most one $M(e)$
besides itself. $M(e)$ meets $N_s$ only through an endpoint, each endpoint lying in at most one cone,
so at most two $N_s$; and it meets $M(e')$ only if $e'$ shares an endpoint: at most $2\cdot2$ other edges.
The argument is correct.

*Not Menger.* $B$ is closed (its complement is the union of the open sets $\{v\}$ and $M(e)$). Its
subspace topology is the Baire topology: $O\cap B$ is a union of cylinders by (ii), and a union $W$ of
cylinders $[s]$ equals $\bigl(\bigcup N_s\bigr)\cap B$ since $N_s\cap B=[s]$. `baire-space` is recorded
not Menger (Lean, via `countable-power-menger-implies-compact`). The file asserts "closed subspaces of
Menger spaces are Menger" without proof; it is immediate: given covers $\mathcal W_n$ of closed $F$ by
relatively open sets, extend each member to an open set of $X$ and add $X\setminus F$; finitely many
choices from each cover $X$, and their traces cover $F$. Hence not Markov/strategically Menger, not
σ-relatively compact (chain above).

*Others.* Paracompact (star-finite open covers by nonempty sets are locally finite: a point's member
of the cover is a neighbourhood meeting finitely many). Lindelöf by claim 0. T0 (vertices are open
points; $M(e)$ separates an edge from everything but its endpoints; $N_{x|n}$ separates branches; no
open set of the tree part contains a branch). Not T1 ($e\in\overline{\{v\}}$).

All values verified. ZFC.

## Claim 3: strongly connected + shrinking ⇒ compact — confirmed

Shrinking ⇒ normal (L2), normal + strongly connected ⇒ ultraconnected (L1), L3(d) ⇒ every open cover
contains $X$ ⇒ compact; $k_{\omega,1}$ with $K_n=X$. Tests: indiscrete spaces (shrinking, compact);
Sierpiński (shrinking, compact, and the closed point $0$ has $X$ as its only neighbourhood, as
predicted); uncountable particular point space (strongly connected, not compact, and indeed not
shrinking since not normal); `left-ray-omega-one` (strongly connected, not compact, and not shrinking
as the file shows). The empty space is compact. ZFC.

## Claim 4: `left-ray-omega-one` — confirmed

Open sets are exactly the lower sets (page). $\overline{\{a\}}=[a,\omega_1)$; specialisation total, so
by L4 every subspace is ultraconnected, hence (L3) hereditarily CWN, CWN, strongly CWN, ultranormal;
recorded hyperconnected, ultraconnected, strongly connected, not σ-compact (derived from not Lindelöf;
directly: a compact set must have a maximum, by the cover $\{[0,a]:a\in K\}$, and countably many
bounded sets are bounded). Not $k_{\omega,1}$ since $k_{\omega,1}$ ⇒ σ-compact. Not shrinking: the
proper open sets $[0,a]$ cover and no point has $X$ as its only neighbourhood, so L3(d) applies. ZFC.

## Claim 5: open — partial theorems checked

The reduction is correct: CWN or SCWN ⇒ normal (L2), with strong connectedness ⇒ ultraconnected (L1);
conversely ultraconnected ⇒ CWN, SCWN (L3) and strongly connected (L1). Hyperconnected variant: the
same plus hyperconnectedness. (i) L3(e) is correct. (ii) The monotone homotopy is continuous (checked at
$t=1$ and $t<1$). The "hence weakly contractible" consequence is correct in the stated form (a point
below the compact image of a singular simplex or sphere gives a homotopy to a constant). The candidate
space is a topology and is ultraconnected ($p_{F\cup G}$ lies below $p_F$, $p_G$ and every point of
$F\cup G$; $p_{\{y\}}\le y$), and contains $S^1$ as a subspace (extend $V$ open in $Y$ by all $p_F$, $F\subseteq V$).
Status not checked, as instructed.

## Claim 6: normal + strongly connected ⇒ ultranormal — confirmed

L1 and L3(c). Test: particular point spaces are strongly connected and not normal (excluded); the
excluded point topology is normal, ultraconnected and ultranormal. ZFC.

## Claim 7: Sierpiński ⊔ indiscrete pair ⊔ Arens–Fort — confirmed

Sum facts correct (summands are clopen: closures, subspaces, covers and discrete families split
summand-wise; semiregularity, well-basedness, radiality, weak local compactness pass to clopen
subspaces; $k_1$ and $k_{\omega,1}$ pass to closed subspaces as shown). Recorded values: Arens–Fort
hereditarily CWN, completely normal, shrinking, well-based false, radial false, weakly locally compact
false, $k_1$ false, $k_{\omega,1}$ false; Sierpiński completely normal, shrinking, semiregular false;
indiscrete pair completely normal, shrinking, T0 false. Hereditary CWN of the two small summands by L4
(total specialisation preorders). d-space requires T0. All values verified. ZFC.

## Claim 8: hereditarily CWN + ccc ⇒ countable spread — confirmed

The family $\{\overline{\{d\}}\cap W\}$ is closed in $W$ and discrete in $W$ (an open set meets
$\overline{\{d\}}$ iff it contains $d$); CWN of the subspace $W$ gives disjoint sets open in $W$, hence
in $X$. Separable ⇒ ccc and countable π-weight ⇒ ccc are immediate. No separation axiom used. ZFC.

## Claim 9: Sierpiński ⊔ βℕ — confirmed

Sierpiński is extremally disconnected (closures of $\emptyset,\{1\},X$ are $\emptyset,X,X$), βℕ recorded
ED; sums of ED spaces are ED. βℕ recorded not locally connected; Sierpiński recorded not R0; both
properties pass to clopen subspaces. Compact (finite sum of compact spaces), not T1. ZFC.

## Claim 10: $X_F=\beta\mathbb N\cup\{r\}$ — confirmed

Topology well defined; βℕ carries its own topology as a (closed) subspace; $\{r\}$ open; $p,q\le r$.
Compact (union of two compact sets), T0, not T1.

- $f$ continuous: preimages of open $V\ni0$ contain $p,q,r$ and are open; of $V\not\ni0$ avoid $p,q,r$.
  $\mathrm{coz}(f)=E$, $\mathrm{coz}(g)=\mathbb N\setminus E$ (the extension vanishes at every free
  ultrafilter). The $h$ argument is correct: $h=0$ on $Z_1\supseteq\overline E\ni p$, $h=1$ on
  $Z_2\ni q$, but $h(p)=h(r)=h(q)$. Not zero-set F.
- F-space: for $y\in\beta\mathbb N\setminus\{p,q\}$, $y$ has a base of βℕ-open sets avoiding $p,q$,
  which are open in $X_F$, so $y\in\overline{W_j}$ iff $y\in\mathrm{cl}_{\beta\mathbb N}(W_j\cap\beta\mathbb N)$;
  $r\in\overline{W_j}$ iff $r\in W_j$; and the case analysis at $p$ (and $q$) is correct, using that a
  cozero set contains all or none of $p,q,r$. βℕ is an F-space since ED (disjoint open sets have disjoint
  closures). Correct.

ZFC (free ultrafilters containing the evens and the odds exist by the ultrafilter lemma).

## Claim 11: `pol-space` hereditarily realcompact, not submetacompact — confirmed

Recorded: submetrizable (asserted), completely regular, cardinality at most $\mathfrak c$, submetacompact
false (asserted). The theorem file
`content/theorems/submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact.md`
has exactly the hypotheses submetrizable, completely regular, cardinality ≤ $2^{\mathfrak c}$ (status
lean, axioms none). All three are hereditary (restrict the coarser metrizable topology). ZFC.

## Claim 12: `discrete-reals-closed-extension` — confirmed

Recorded finite CB rank (derived, lean) and hyperconnected; every nonempty open set contains $p$. The
non-submetacompactness argument is correct: some $\mathcal V_n$ has only finitely many members
containing $p$, hence only finitely many nonempty members, each inside some $\{p,d\}$. ZFC.

## Claim 13: quasi-sober + compact open base ⇒ strongly Choquet — confirmed

The strategy is legal ($x_n\in V_n\subseteq U_n$), $U_{n+1}\subseteq V_n\subseteq U_n$ so
$\bigcap U_n=\bigcap V_n$. Zorn step correct (for a chain, the traces on compact $V_n$ are nested
nonempty closed subsets of $V_n$). Irreducibility uses that the $V_n$ decrease. The generic point $x$
lies in every $V_n$ since $V_n$ is an up-set. Sober ⇒ quasi-sober by the sober page, so spectral spaces
qualify. Test: indiscrete spaces satisfy both sides. ZFC (Zorn).

## Claim 14: Scott ⇒ $k_1$ — confirmed

Sets with a least element are compact; down-closure via $\{x,y\}$; $D'=D\cap{\uparrow}d_0$ is directed
with the same least upper bound $s$ (any upper bound of $D'$ bounds $D$, since every $d\in D$ lies
below some element of $D'$), and $K=D'\cup\{s\}$ has least element $d_0$; every open $U\ni s$ is
Scott-open, so meets $D'$, giving $s\in A$. This works for every least upper bound (preorder), as the
Scott-open definition requires. Test: indiscrete spaces have the Scott topology and are $k_1$. ZFC.

## Claim 15: cardinality < 𝔠 + weight > 𝔠 — independent; ZFC equivalence confirmed with repair, zfc: false

Both directions of "such a space exists iff $2^\kappa>\mathfrak c$ for some $\kappa<\mathfrak c$" are
proved in ZFC.

- (⇒) the topology itself is a base of size $\le2^{|X|}$. Correct.
- (⇐) $\kappa$ is infinite (else $2^\kappa$ is finite). The file defines the independent family but
  does not verify independence. **Repair:** the set $P$ of pairs $(F,\mathcal F)$ has size $\kappa$; for
  distinct $Y_1,\dots,Y_n,Z_1,\dots,Z_m\subseteq\kappa$ choose a finite $F$ containing a point of each
  symmetric difference of two of them, so the traces on $F$ are pairwise distinct, and take
  $\mathcal F=\{Y_i\cap F\}$; then $(F,\mathcal F)\in\bigcap A_{Y_i}\setminus\bigcup A_{Z_j}$. So the
  $A_Y$ are distinct and independent, $2^\kappa$ of them. The finite intersection property argument
  is correct (choose $\eta_k\in J_k$ outside the finitely many $\xi_i$). Character: if a base $\mathcal B$
  of $\mathcal U$ had $|\mathcal B|<2^\kappa$, choosing $B_\xi\subseteq A_\xi$ in $\mathcal B$, some fibre
  is infinite because $2^\kappa>\max(|\mathcal B|,\aleph_0)$; then $B\subseteq\bigcap_JA_\xi$ while
  $\kappa\setminus\bigcap_JA_\xi\in\mathcal U$, giving $\emptyset\in\mathcal U$. The space
  $\kappa\cup\{\infty\}$ is well defined (ultrafilter), $|X|=\kappa<\mathfrak c$, and any base of $X$
  yields a local base at $\infty$, whose traces form a base of $\mathcal U$; so $w(X)\ge2^\kappa>\mathfrak c$.
- Axioms: nonexistence follows from CH (then $\kappa<\mathfrak c$ means $\kappa\le\aleph_0$); "under MA"
  rests on the cited Martin–Solovay theorem $2^\kappa=\mathfrak c$ for $\kappa<\mathfrak c$, not proved
  here but not needed. Existence needs a model with some $\kappa<\mathfrak c<2^\kappa$, e.g.
  $2^{\aleph_0}=\aleph_2$, $2^{\aleph_1}=\aleph_3$ (Easton or two-step Cohen forcing; citation, status
  not checked as instructed). The claim is correctly marked independent; it is not a ZFC claim.

## Claim 16: C-space ⇒ open path components — confirmed

${\uparrow}y$ is path connected by the two-valued path; in a C-space every $x$ has the neighbourhood
$\mathrm{int}\,{\uparrow}y$ inside a path connected set containing $x$. B ⇒ C correct. ZFC.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "L5 correct; star-finite refinement is an open cover (Lean def); tested on indiscrete and particular-point spaces", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "topology well defined; paracompact and hereditarily paracompact refinements checked; not Lindelof via the points 0 in each spine; all listed values verified", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "star-finiteness verified (only the parent edge of s leaves cone(s); cones of the antichain C disjoint); B closed with Baire topology, baire-space recorded not Menger; closed-subspace heredity of Menger proved in report", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "shrinking => normal => (with strongly connected) ultraconnected => every open cover contains X; tested on indiscrete, Sierpinski, particular-point, left ray", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "total specialisation order gives hereditary ultraconnectedness; not shrinking by L3(d); not sigma-compact", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "open; reduction to ultraconnected spaces, path connectedness and monotone homotopy lemma checked; status not checked", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "L1 + L3(c)", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "sum facts checked; summand values recorded (Arens-Fort HCWN, shrinking, not well-based/radial/WLC/k1/k_omega1; Sierpinski not semiregular; indiscrete pair not T0)", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "discrete family of point closures in the open set W; no separation axioms needed", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "ED sums; betaN recorded ED and not locally connected; Sierpinski not R0", "zfc": true},
 {"index": 10, "verdict": "confirmed", "note": "construction well defined; not zero-set F via h(p)=h(q); F-space case analysis at p, q, r and other points correct", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "hypotheses of the recorded Lean theorem are hereditary; pol-space recorded not submetacompact", "zfc": true},
 {"index": 12, "verdict": "confirmed", "note": "recorded finite CB rank; theta-refinement argument correct", "zfc": true},
 {"index": 13, "verdict": "confirmed", "note": "Zorn/minimal closed set argument correct; sober implies quasi-sober", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "D' = D cap up(d0) has the same lub and K = D' + {s} has a least element; works for every lub", "zfc": true},
 {"index": 15, "verdict": "repaired", "note": "independent (needs CH-type axiom for nonexistence, e.g. 2^aleph0=aleph2<2^aleph1 for existence); both directions of the ZFC equivalence proved; repair: verification that the A_Y family is independent supplied; MA remark rests on cited Martin-Solovay, not needed", "zfc": false},
 {"index": 16, "verdict": "confirmed", "note": "up-sets of points are path connected; C-space gives path connected neighbourhoods", "zfc": true}
]
```

This report was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
