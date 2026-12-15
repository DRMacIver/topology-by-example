# Referee report: R2-Q-core-compact-normal.md

Definitions checked against `content/properties/{core-compact,weakly-locally-compact,locally-relatively-compact,
locally-compact,normal,pseudonormal,collectionwise-normal,strongly-collectionwise-normal,dim-at-most-one,
finite-dimensional,weakly-infinite-dimensional,compact,paracompact,hereditarily-paracompact,shrinking,fully-t4,
completely-normal,ultraconnected,hyperconnected,t0,t1}.md`.

## S1. The space X(H) (JSON index 0)

**Input H.** The coded cylinder space is recorded in Lean as core-compact (`instance`), not weakly locally
compact (`CodedCylinderSpace.not_weaklyLocallyCompactSpace`, the proof shows the empty word $e$ has no compact
neighbourhood), T₁ (instance), not hyperconnected (`CodedCylinderSpace.not_preirreducibleSpace`, two disjoint
one-bit cylinders). So $H$ with $h_0=e$ exists in ZFC.

*Defect (harmless):* the alternative "or the Hofmann–Lawson space" is unsupported. That space is recorded as
not locally compact, but weakly locally compact is recorded as **unknown** (open problem
`dcpo-and-core-compact-main-questions`), so it is not known to have a point with no compact neighbourhood.
Delete the alternative; the coded cylinder space suffices.

**Topology.** Reconstructed and confirmed. $\langle f,\mathcal G\rangle$ determines $(f,\mathcal G)$
($f(h)=\sup\{y\in(0,1):(h,y)\in W_f\}$, including $f(h)=0$). Arbitrary unions: $\sup f_i$ is lsc, $\bigcup\mathcal
G_i$ down-closed, $f_i>t$ on $G$ gives $\sup f_i>t$. Finite intersections: $W_{\min}=W_f\cap W_g$, intersection
of down-closed families down-closed, condition preserved. $\varnothing=\langle0,\varnothing\rangle$,
$X=\langle1,\text{all}\rangle$ (valid since $1>t$). So it is a topology.

*Defect (harmless):* "the trace on $H\times L$ is exactly the product topology" is true only if $L=(0,1)$ carries
the topology of initial segments $\{(0,a)\}$ (then $W_f=\bigcup_r\{f>r\}\times(0,r)$ and conversely). With the
Euclidean topology on $(0,1)$ it is false ($H\times(\tfrac12,1)$ is not some $W_f$). Nothing later uses the
product description; all arguments are in terms of $W_f$. State $L$'s topology explicitly.

**Specialization.** $r\in\overline{\{p\}}$ iff every open set containing $r$ contains $p$. Checked:
$z_{G,t}\in\overline{\{(h,y)\}}$ for $h\in G$, $y\le t$ (as $f>t\ge y$ on $G$), and
$z_{G,t}\in\overline{\{z_{G',t'}\}}$ for $(G',t')\le(G,t)$ (down-closure).

**(a) Ultraconnected: confirmed.** $r=z_{G\cup G',\max(t,t')}$ works for both kinds of point, as written.
Consequences confirmed from the page definitions: normal and pseudonormal (one of two disjoint closed sets is
empty); collectionwise normal (members of a discrete family are pairwise disjoint, so at most one is nonempty);
strongly collectionwise normal (any neighbourhood $R$ of the diagonal contains $U\times U$ for open $U\ni r$, and
$U\ni p,q$, so $R=X\times X$); $\dim\le0$ (in a finite open cover some member is $X$; empty cover impossible
since $X\neq\varnothing$), hence dim ≤ 1 and finite-dimensional; weakly infinite-dimensional ($L_n=\varnothing$).
Consistency with recorded theorems: X(H) has no closed point ($\overline{\{z_{G,t}\}}\ni z_{G\cup\{h\},t}$,
$\overline{\{(h,y)\}}\ni(h,y')$ for $y'>y$), so `ultraconnected-has-closed-point-implies-compact` does not
apply; it is not countably compact (the countable cover in (d) with $c_n\to1$), so by
`ultraconnected-countably-metacompact-implies-countably-compact` it must fail countable metacompactness, which
is not claimed. It is not sober ($\overline{\{h\}\times L}$ is irreducible with no generic point, since a
generic point would lie in every $W_{\varepsilon1_N}$), consistent with `sober-core-compact-implies-locally-compact`.

**(b) Core-compact: confirmed**, checked at every kind of point and level.

- Fibre fact: an open set's trace $W_k\ni(h',s)$ means $k(h')>s$, so it contains $P\times(0,s]$ with
  $P=\{k>s\}$. Correct.
- $M\ll N$ in $H$, $0<s<t$ $\Rightarrow$ $M\times(0,s)\ll N\times(0,t)$: for each $h'\in N$ the point $(h',s)$ is
  in $N\times(0,t)$; the chosen member contains $P_{h'}\times(0,s]$; finitely many $P_{h'}\cap N$ cover $M$.
  Correct (covers by $X$-open sets, traces are $W_k$'s).
- Point $(h,y)$, $y<f(h)$: $V=\langle s1_M,\varnothing\rangle$ is open ($M$ open, so $s1_M$ lsc), contains
  $(h,y)$, lies in $U$ ($f>t>s$ on $M\subseteq N$), and $V\ll U$ because a cover of $U$ covers
  $N\times(0,t)\subseteq W_f$. Correct.
- Point $z_{F,s}$ (any finite $F$, any level $s$): $M\supseteq F$, $M\ll N$ exists (finite unions of $\ll$ are
  $\ll$). $V=\langle s'1_M,\downarrow(F,s)\rangle$ is open ($G\subseteq F\subseteq M$, $t\le s<s'$), lies in $U$
  (down-closure; $s'<s''<f$ on $M$). A cover of $U$: the $2^{|F|}-1$ points $z_{G,s}$, $\varnothing\ne G\subseteq F$,
  each lie in one member, which by down-closure (same $G$, lower $t$) contains all $z_{G,t}$, $t\le s$; the
  part $M\times(0,s')$ is finitely covered by the lemma (with $N\times(0,s'')\subseteq W_f$). This is exactly
  the point where earlier constructions broke: here the $Z$-part of $V$ is $\{z_{G,t}:G\subseteq F,\ t\le s\}$,
  finitely many "columns" each with a top element. Correct.

**(c) $(h_0,y_0)$ has no compact neighbourhood: confirmed**, for every $y_0$, and for every compact $K$
whatsoever (so compact neighbourhoods containing added points $z_{G,t}$ are included). $\hat
O_N=\langle1_N,\{(G,t):G\subseteq N\}\rangle$ is open (condition $1>t$), the family is directed, covers $K$
(points $(h,y)$ via $h\in C$, $y<1$; points $z_{G,t}$ via finite $G\subseteq C$), so $K\subseteq\hat O_{N^*}$
and then $C\subseteq N^*$ (for $(h,y)\in\hat O_{N^*}$, $1_{N^*}(h)>y>0$). Hence $C$ is compact in $H$, and
$C\supseteq\{f>y_0\}\ni h_0$, contradicting the choice of $h_0$. So not weakly locally compact, hence not
locally compact and not locally relatively compact (recorded implications to weakly locally compact).

**The two historical failure modes.** (i) Compactness: X(H) is not compact; the cover
$\langle c,\{(G,t):t<c\}\rangle$, $c\in(0,1)$, is valid (constant $c$, condition $c>t$), increasing, covering,
with no member equal to $X$. (Also implied by (c).) (ii) Core-compactness: verified directly above at points
$(h,y)$ and $z_{F,s}$ for all $F$, $s$.

**Failures of the four properties.** X(H) is core-compact and not locally relatively compact, so T1–T4 (checked
below) give not paracompact (hence not hereditarily paracompact), not shrinking, not fully T₄, not completely
normal. Direct witness for complete normality, as a cross-check of T4 step 1: for $h\ne h'$ the points
$z_{\{h\},1/2}$ and $z_{\{h,h'\},1/3}$ are incomparable in the specialization order (separated by
$\langle1,\downarrow(\{h\},\tfrac12)\rangle$ and $\langle1,\downarrow(\{h,h'\},\tfrac13)\rangle$), so the
singletons are separated, but both lie in $\overline{\{(h,\tfrac13)\}}$, so every pair of open neighbourhoods
shares $(h,\tfrac13)$. So the example indeed fails complete normality and does not contradict T4.

**(d) remaining values.** T₀: confirmed (uses T₀ of $H$; the coded cylinder space is T₁). Not T₁: confirmed
($z_{\{h\},y}\in\overline{\{(h,y)\}}$). Not hyperconnected: confirmed ($\langle1_{N_i},\varnothing\rangle$
disjoint, nonempty; $N_i$ from the recorded Lean result).

Verdict index 0: **confirmed**, ZFC (with the two presentational defects above, neither affecting any value).

## Lemma A and T1–T4 (indices 1–5)

**Lemma A: confirmed** (also the relative version: $U\setminus D$ is open in $U$, hence in $X$).

**Index 1, T4 (completely normal + core-compact ⇒ weakly locally compact): confirmed.** Step 1 correct (both
open neighbourhoods contain $a$). Step 2: after intersecting with $U$, $a\in O\subseteq U$ and
$\overline O\subseteq X\setminus P\subseteq U\cup\overline{\{a\}}$. Step 4: in the case $V_1=X$ every open set
containing $a$ contains $\overline{\{a\}}$, so $\Sigma=\varnothing$; otherwise comparability and
$\sigma\in V_1\not\ni m$ force $m\in\overline{\{\sigma\}}$. Step 5: $m\notin V_2$, so
$K\setminus V_2=\Sigma\cup\{m\}$ is covered by the member at $m$, and $K\cap V_2=\overline O\cap V_2$ is covered
finitely via $V_2\ll V_1$ applied to the traces plus $V_1\setminus\overline O$. Tested against indiscrete,
Sierpiński, particular-point and cofinite spaces (all weakly locally compact, no contradiction).

**Index 2, T3 (shrinking): confirmed.** **Index 3, T1 paracompact: confirmed** (closure in $U$ of a set meeting
finitely many members lies in their union; finite unions of sets way below $U$ are way below $U$; $\ll$ in an
open subspace coincides with $\ll$ in $X$). **Index 5, T1 hereditarily paracompact ⇒ locally compact:
confirmed** (apply to each open $U\ni a$). **Index 4, T2 fully T₄: confirmed**; the recorded
`fully-t4-implies-paracompact` is Lean-verified (`FullyT4Space.paracompactSpace`), and the direct
double-point-star proof is also correct.

All ZFC, no citations.

## S2. Open extension of the coded cylinder space (index 6)

Recorded (Lean): open extension core-compact iff, locally compact iff (and $Y$ is not weakly locally compact,
so not locally compact), compact, paracompact, ultraconnected. Fully T₄ and shrinking: every open cover contains
$Y^\triangledown$; $\{Y^\triangledown\}$ is a point-star refinement, and $W=Y^\triangledown$ for that member,
$\varnothing$ for the others, is a shrinking. Strongly collectionwise normal and normal from ultraconnected.
Compact gives weakly locally compact and locally relatively compact. Not hereditarily paracompact: $Y$ is not
paracompact (recorded, `CodedCylinderSpace.not_paracompactSpace`).

Not completely normal: via `open-extension-completely-normal` (iff) it needs $Y$ not completely normal. The note
appeals to "regular core-compact spaces are locally compact (B notes)", which is not a recorded theorem.
**Repair:** apply T4 of this note directly ($Y$ core-compact and not weakly locally compact, so not completely
normal); alternatively, the B-notes claim follows from Lemma A (regularity gives open $O\ni x$ with
$\overline O\subseteq V\ll U$, so $\overline O$ is compact).

Verdict index 6: **repaired**, ZFC.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Topology, ultraconnectedness, core-compactness at (h,y) and every z_{F,s}, and absence of any compact neighbourhood of (e,y0) all checked from the definitions; not compact; fails complete normality directly (incomparable z_{{h},1/2}, z_{{h,h'},1/3} under (h,1/3)). Minor: L must carry the initial-segment topology for the 'product topology' remark; drop the Hofmann-Lawson alternative (its weak local compactness is unknown). Uses coded cylinder space (Lean).", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "T4 proof checked step by step; consistent with X(H).", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "T3 via Lemma A.", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "T1 via locally finite refinement and Lemma A.", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "Recorded fully-t4-implies-paracompact (Lean) plus T1; direct proof also correct.", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "T1 applied in every open subspace.", "zfc": true},
 {"index": 6, "verdict": "repaired", "note": "All values from recorded open-extension theorems and coded-cylinder values; 'Y not completely normal' should cite T4 (or Lemma A for regular core-compact => locally compact) instead of the unrecorded B-notes claim.", "zfc": true}
]
```

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
