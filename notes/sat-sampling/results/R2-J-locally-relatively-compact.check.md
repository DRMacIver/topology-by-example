# Referee report: R2-J (locally relatively compact against covering properties)

I checked every proof against the definitions in `content/properties/` (LRC: every point lies in an
open set with compact closure; no separation axioms assumed anywhere). I also checked the recorded
spaces `diagonal-sequence-line`, `khalimsky-omega-one`, `rationals-closed-extension`,
`rationals-open-extension` and `particular-point-countable`, and the operators `closed-extension` and
`open-extension`.

## Preliminaries

- **(P1)** (Ishikawa, decreasing closed sets). Both directions check line by line. In ⇒, $n(V)$
  exists because $\mathcal V$ refines $(U_n)$. $F_k\subseteq G_k$ holds because the $U_n$ increase,
  and $x\notin G_N$ holds with $N$ the largest $n(V)$ over the finitely many $V\ni x$. In ⇐, the
  covering argument and the point-finiteness argument ($x\notin G_m$ excludes every $V_{n,k}$ with
  $n>m$) are correct, with $G_{-1}=X$ handling $n=0$. This is also recorded as
  `countably-metacompact-decreasing-closed-sets`. **Correct.**
- **(P2)** (closed continuous surjections). $H_n$ is open, $H_n\supseteq F_n$, and
  $\bigcap H_n=\emptyset$ because $f$ is onto. **Correct.**
- **(P3a–c)** (products with a compact factor). (a) $\overline{U\times K}=\overline U\times K$, and a
  product of two compact spaces is compact by the tube lemma. (b) $H_n$ is open by the tube lemma, and
  $\bigcap H_n=\emptyset$ needs $K\neq\emptyset$. (c) Open continuous surjections preserve
  core-compactness: the argument is correct, and the projection $X\times K\to K$ is an open
  surjection when $X\ne\emptyset$. **Correct.**

## Theorem A (indices 0–5)

1. Step 1 is correct (closure of a finite union of sets with compact closure).
2. Step 2 is correct. The sets $\overline{G_n}$ are compact and $\overline{G_n}\subseteq G_{n+1}$.
3. Step 3 is correct. A compact set lies in one member of the increasing open cover $(G_n)$, so
   $X$ is hemicompact, hence σ-compact. With weak local compactness (recorded theorem
   `locally-relatively-compact-implies-weakly-locally-compact`), $X$ is σ-locally compact.
4. Step 4 is correct, with the indices checked:
   - $A_n\subseteq O_n$, and the $A_n$ cover $X$ (with $G_0=G_{-1}=\emptyset$).
   - For $k\ge n+3$, $O_n\subseteq G_{n+1}\subseteq\overline{G_{k-2}}$, which $O_k$ misses. So each
     member of $\mathcal V$ meets only members coming from $O_{n-2},\dots,O_{n+2}$, and finitely
     many members come from each $A_n$. Hence $\mathcal V$ is star finite.
   - $G_m$ misses $O_n$ for $n\ge m+2$, so $\mathcal V$ is locally finite.

   Star finite gives strongly paracompact. Locally finite gives paracompact, then countably
   paracompact, metacompact (locally finite implies point finite) and countably metacompact.

Small spaces: indiscrete, finite and cofinite spaces are LRC and Lindelöf, and are indeed strongly
paracompact (finite subcovers), so they do not break the theorem. The remark about
`particular-point-countable` is right: that space is weakly locally compact and countable, but not
LRC.

- Index 0 (LRC + Lindelöf ⇒ countably metacompact): **confirmed.**
- Index 1 (⇒ metacompact): **confirmed.**
- Index 2 (⇒ paracompact): **confirmed.**
- Index 3 (⇒ strongly paracompact): **confirmed.**
- Index 4 (⇒ countably paracompact): **confirmed.**
- Index 5 (⇒ hemicompact): **confirmed.**

All of Theorem A is ZFC.

## Index 6: Space E

The recorded diagonal sequence line is ZFC (built by transfinite recursion). Its recorded values
check out:
- locally compact (`locally-compact.md`, Lean);
- not countably metacompact (`countably-metacompact.md`, Lean);
- its topology refines the usual topology of $\mathbb R$ (`submetrizable.md`), so it is Hausdorff.

It is not compact (a compact space is countably metacompact), so $\alpha X$ is compact Hausdorff with
$X$ open and dense. Hence $\varphi$ is onto, and $E=\varphi^{-1}(X)$ is well defined and open in
$\beta D$.

- **T₂, locally compact, LRC:** $E$ is an open subspace of a compact Hausdorff space. Correct.
- **Core-compact:** locally compact implies core-compact (take $V=\operatorname{int}K$ for a compact
  neighbourhood $K\subseteq U$). Correct.
- **Extremally disconnected:** the $\beta D$ argument and the passage to an open subspace are both
  correct.
- **Basically disconnected, F-space:** immediate from extremal disconnectedness. Correct.
- **No nontrivial convergent sequence:** the recursion gives pairwise disjoint $A_k$ (since
  $A_{k+j}\subseteq B_k$). Correct for Hausdorff extremally disconnected spaces.
- **Not countably metacompact:** $\varphi|_E$ is closed by the trace argument, then apply (P2).
  Correct. This gives not metacompact, not countably paracompact, not paracompact, not strongly
  paracompact, and not Lindelöf (by Theorem A).
- **Not pseudocompact:** $E\to X\to\mathbb R$ is continuous and onto $\mathbb R$. Correct.
- **Cardinality less than $\mathfrak c$ false:** $E$ maps onto a set of size $\mathfrak c$. Correct.
- **Zero-dimensional (minor repair):** the file says this is "inherited from βD" without proof.
  Repair: $\beta D$ is compact Hausdorff, hence regular. Given $x\in W$ open, choose an open $V$ with
  $x\in V\subseteq\overline V\subseteq W$. Then $\overline V$ is clopen by extremal disconnectedness.
  So $\beta D$ has a clopen base, and so does its subspace $E$.

All values are ZFC. The aside on $\beta\mathbb N\setminus\{p\}$ is not in the JSON, but I checked it
and it is correct.

**Confirmed with repair** (the one-line zero-dimensionality proof).

## Index 7: Space Y₁

**Mislabelling (repair).** The file names $Q^*$ as "the recorded `rationals-closed-extension`" and
describes its open sets as the open sets of $\mathbb Q$ together with $Q^*$. That description is the
**open extension**, recorded as `rationals-open-extension`.

The recorded closed extension $\mathbb Q^+$ is a different space: every nonempty open set contains
the new point. It is not compact, since $\mathbb Q^+$ is compact iff $\mathbb Q$ is
(`closed-extension-compact`). It is not LRC either, since every nonempty open set has closure
$\mathbb Q^+$. So the claims would fail for the space the id names.

All proofs in the file use the explicit description, and for that space (= `rationals-open-extension`)
they are correct:
- **Compact:** the only open set containing $\infty$ is the whole space.
- **Not core-compact:** with $U=\mathbb Q$, any $V\ll U$ is open in $\mathbb Q$. The increasing cover
  $W_k=\{q:|q-r|>1/k\}$, with $r$ irrational in an interval inside $V$, has no single member
  containing $V$. So $V\not\ll U$.
- **Values of $Y_1=X\times Q^*$:**
  - LRC by (P3a), hence weakly locally compact;
  - not countably metacompact by (P3b), so the stronger covering properties fail too;
  - not core-compact by (P3c), hence not locally compact;
  - not pseudocompact, because $(x,k)\mapsto x$ is continuous and unbounded;
  - not T₁, because every open set containing $(x,\infty)$ contains $(x,q)$;
  - not Lindelöf, by Theorem A.

Repair: replace `rationals-closed-extension` with `rationals-open-extension` throughout (also in the
smaller line-7 witness $Q^*\sqcup\mathbb N$). ZFC.

**Confirmed with repair.**

## Index 8: Space KL

I checked the topology against `khalimsky-omega-one/index.md`.
- $\{\omega_1\}$ is closed, so $\omega_1$ is an open subspace. The subspace topology is given by
  condition 2 of the definition.
- The least neighbourhoods of odd points, of $0$ and of even successors are as stated.
- **Minor imprecision.** At a limit $\lambda$, the set $(\beta,\lambda+1]$ is **open only when
  $\beta$ is even**. For odd $\beta$, the point $\beta+1$ is an even successor and would need
  $\beta\in U$. Every $(\beta,\lambda+1]$ is still a neighbourhood of $\lambda$, and those with
  $\beta$ even form an open base. Every use in the file needs only "neighbourhood base", or can take
  $\beta$ even, so nothing breaks.
- **Coarser than the order topology:** every point of a KL-open set has an order-open basic
  neighbourhood inside it. Correct. Hence bounded closed intervals are compact and KL is countably
  compact (countable compactness passes to coarser topologies).
- **LRC:** a point $\delta>\sup B+1$ has a neighbourhood missing $B$. So $\overline B\subseteq[0,\sup
  B+1]$, a compact set, and $\overline B$ is a closed subset of it. Correct. The "similarly below"
  clause is unnecessary, and as worded slightly off: $\min B-1$ can lie in $\overline B$.
- **Strongly connected:** the induction is correct, including the limit step.
- **Not R₀, not T₁:** $0\in\overline{\{1\}}$ while $\{1\}$ is open. Correct.
- **T₀:** checked directly (odd singletons are open; two even points $\alpha<\gamma$ have
  $\gamma\ge\alpha+2$, outside $\alpha$'s basic neighbourhoods).
- **Not Lindelöf:** the initial segments $[0,\alpha)$, $\alpha$ limit, are open. This also gives not
  Menger and not Markov Menger (Markov Menger ⇒ Menger ⇒ Lindelöf), and not σ-compact, not
  σ-locally compact, not hemicompact, not σ-relatively compact (each implies Lindelöf). Correct.
- **Countably metacompact, pseudocompact:** both follow from countably compact (a finite subcover is
  point finite; the continuous image in $\mathbb R$ is countably compact, hence bounded). Correct.
- **First countable:** each limit $\lambda<\omega_1$ has countable cofinality. Correct.
- **Scattered:** the least element of a nonempty set of even points is isolated in it, and any odd
  point is isolated. Correct.
- **Connected:** follows from strongly connected. Correct.

ZFC. **Confirmed** (with the cosmetic note about even $\beta$).

## Index 9: Space M

M is the cofinite naturals times an uncountable discrete space, that is, a sum of $\aleph_1$
compact clopen T₁ summands.
- **LRC and locally compact:** every subset of $\mathbb N_{\rm cof}$ is compact.
- **Not of second category:** each $N_k=\{k\}\times D$ is closed, with empty interior because
  nonempty open sets are infinite. $M$ is the countable union of the $N_k$, so it is meagre.
- **Not Lindelöf:** the summands form an open cover with no countable subcover. This also gives not
  Menger, not σ-compact, not σ-locally compact, not hemicompact.
- **T₁, not T₂:** inherited from the summands.
- **Paracompact and strongly paracompact:** take a finite subcover in each summand and intersect
  with the summand. The result is locally finite and star finite.

All correct; ZFC. **Confirmed.**

## Index 10: Space P⁺

The space is `particular-point-countable` plus an isolated point $q$; the definition matches the
recorded space.
- **Not countably metacompact, not metacompact:** the sets $F_n$ are closed and decreasing with empty
  intersection, and every open set containing $F_n$ contains $p$. Apply (P1).
- **Compact sets are finite:** shown with the cover by the $\{p,y_n\}$, $\{p\}$, $\{q\}$. This gives
  hemicompact, σ-compact, weakly locally compact and σ-locally compact.
- **Countable, countably infinite:** immediate.
- **Not connected, not path connected, not σ-connected, not strongly connected:** $\{q\}$ is clopen.
- **Not LRC:** $\overline{\{p\}}=P$ is infinite, so not compact.

All correct; ZFC. **Confirmed.**

## Index 11: open (LRC + not countably metacompact + cardinality $<\mathfrak c$)

The status is not checked, as instructed. I checked the partial theorem:
- By Theorem A, such a space is not Lindelöf, hence uncountable (countable spaces are Lindelöf).
- So under CH the combination is impossible.

The partial theorem is correct. It is a ZFC theorem of the form "CH ⇒ impossible"; the
impossibility itself uses CH. The remarks in "What was tried" are heuristics and make no claims.

**Confirmed** (partial theorem only).

```json
[
  {"index": 0, "verdict": "confirmed", "note": "Theorem A: exhaustion by G_n with compact closures; star-finite and locally finite refinement checked index by index.", "zfc": true},
  {"index": 1, "verdict": "confirmed", "note": "Theorem A: the refinement is locally finite, hence point finite.", "zfc": true},
  {"index": 2, "verdict": "confirmed", "note": "Theorem A: locally finite open refinement.", "zfc": true},
  {"index": 3, "verdict": "confirmed", "note": "Theorem A: star-finite refinement (members from O_n and O_k disjoint for |n-k|>=3).", "zfc": true},
  {"index": 4, "verdict": "confirmed", "note": "Theorem A: paracompact implies countably paracompact.", "zfc": true},
  {"index": 5, "verdict": "confirmed", "note": "Theorem A: compact sets lie in some G_n, so the closures of the G_n witness hemicompactness.", "zfc": true},
  {"index": 6, "verdict": "repaired", "note": "Space E: every value checked; zero-dimensionality was asserted without proof. Repair: beta D is compact Hausdorff and extremally disconnected, so the closure of V with x in V and cl V inside W is a clopen neighbourhood; open subspaces inherit a clopen base.", "zfc": true},
  {"index": 7, "verdict": "repaired", "note": "Mislabel: Q* as explicitly described (open sets of Q plus the whole space) is the recorded rationals-open-extension, not rationals-closed-extension; the recorded closed extension is neither compact nor LRC. With the id corrected, all proofs (compact, not core-compact, P3a-c, not pseudocompact, not T1, not Lindelof) are correct.", "zfc": true},
  {"index": 8, "verdict": "confirmed", "note": "Space KL: topology matches the recorded khalimsky-omega-one; all values checked. Cosmetic: (beta, lambda+1] is open only for even beta (a neighbourhood otherwise), which affects no argument.", "zfc": true},
  {"index": 9, "verdict": "confirmed", "note": "Space M: sum of aleph_1 cofinite-naturals; meagre via the closed nowhere dense levels {k} x D; all values checked.", "zfc": true},
  {"index": 10, "verdict": "confirmed", "note": "Space P+: P1 witness F_n = tails of the y_n; compact sets finite; {q} clopen; not LRC since cl{p} = P is infinite.", "zfc": true},
  {"index": 11, "verdict": "confirmed", "note": "Open status not checked; the partial theorem (such a space is uncountable by Theorem A, so impossible under CH) is correct. CH is used only as the hypothesis of the stated implication.", "zfc": true}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
