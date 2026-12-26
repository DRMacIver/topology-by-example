# Property I, check 7c: `property-I-7c.md`, section 7 (Propositions 24-26)

Second reader, 23 December 2026, begun 04:07:18 UTC (`date`). READ for this: section 7, `property-I-7b.md` 3, 6 (Theorem C) and 8, `property-I-check-7b.md`. MEMORY marks facts not looked up. PROVED: argument here.

## 0. Errors first
No step is false. To be added:
1. **25:** that S lies in Gamma_mu for a later mu is asserted. It needs that S is closed under restriction (section 2).
2. **25:** "the successors in it" are uncountable needs that the levels of S cap T0, as a tree of its own, are countable. True, as they are antichains of S.
3. **24:** the diagonal intersection must also keep the decisions (t u {k}, B_k), not only avoid the bad k.
4. **26 (iii)** is a remark on methods, not a proposition; no proof is given or claimed for "another kind of step is needed".

| Item | Verdict |
|---|---|
| Laver property of all steps; cov(M) = aleph1 | CORRECT |
| Proposition 24 (Z) | CORRECT (item 3 written out) |
| Proposition 25 (O) | CORRECT AFTER REPAIR (items 1, 2) |
| Proposition 26 (i), (ii) | CORRECT |
| 26 (iii) | remark, plausible |
| "E is not decided", the failure points for Q-sets | accurate as stated; not examined further |

**Contradictions looked for.** Borel's conjecture with no Souslin tree and c = 2^aleph1 = aleph2 occurs in the notes already (Mathias forcing alternated with R), so Z and O do not conflict with the cell. The rules of all files are consistent with the profile (section 4). The inaccessible cardinal is used only for the sealing, not for Z or O.

## 1. Laver property, cov(M), Proposition 24
*The steps.* Collapses and the sigma-closed poset H' add no reals. The countable-support product of Sacks forcing has the Sacks property (MEMORY), hence the Laver property. M(D) for a Ramsey ultrafilter D: let h be a name below a ground function. By pure decision for finitely many values and a diagonal intersection there is B = {b_0 < b_1 < ...} in D such that for each s inside {b_0,...,b_{n-1}} the condition (t0 u s, B minus b_n) decides h(n), up to a fixed shift of n. So h(n) has at most 2^n values, and a slower width comes from thinning B further. Q_T adds no new sequence of length omega (Theorem 20; it uses the dominating real m_mu, and Q_T comes after M(D_mu) in the block). So its Laver property is trivial. Countable supports preserve the property for proper steps (MEMORY).
*cov(M).* No real of the last model is Cohen over V, V satisfies CH, and so aleph1 closed nowhere dense sets coded in V cover the line.
*24.* X has size aleph1, so by the kappa-chain condition it is in some V_mu, kappa being aleph2 at the end. V' is the model before M(D_mu), m the real, V'[m] the next model; the rest of the block and of the iteration is a proper iteration with the Laver property over V'[m]. The sequence (sigma_n) is below a function of V'[m], so S is in V'[m].
 Once m_n = k is known, S_n is one of finitely many sets. So for each stem t with n elements and each k there are B_{t,k} in D and S^{t,k} with (t u {k}, B_{t,k}) forcing S_n = S^{t,k}. List S^{t,k} as n+1 words of length k; their D-limits form A_t. For x outside the union of the A_t the set G_t = {k : no word of S^{t,k} is an initial part of x} is in D.
 Given (t0,B), Ramseyness gives B' inside B in D such that for all finite s inside B' and all k in B' above s: k is in G_{t0 u s}, and B' minus (k+1) is inside B_{t0 u s,k}. Then (t0,B') forces, for each n >= |t0|, that x does not extend a member of S_n, because (m_0..m_{n-1}) = t0 u s for such an s and m_n = k. So by density x extends sigma_n finitely often only. All but countably many x in X are of this kind. QED
 This gives Borel's conjecture for sets of reals. Z speaks of metrizable Rothberger spaces: such a space is Lindelöf, so separable, and zero-dimensional, so it embeds in the Cantor space, with an image of strong measure zero. So Z holds.

## 2. Proposition 25
A Souslin tree of the last model may be normalised: S inside 2^{<omega1}, closed under restriction, countable levels, all incompatible nodes different at some place. |S| = aleph1, so S is in some V_nu, nu < kappa.
*S is inside Gamma_{nu+omega1}.* By induction on the length a of s in S: the proper restrictions of s are in S, so in Gamma_{nu+a} (unions at limits); s is in V_nu, so s enters at a stage at most nu+a+1. Let mu = nu+omega1, T = Gamma_mu. It is a limit stage, and S is a subtree of T.
S is still Souslin at every later stage before the end, since an uncountable chain or antichain would persist. After Q_T there is a strictly increasing f : T0 -> R, defined everywhere by (k2) and density.
*S cap T0 uncountable.* Take it with the induced order. Its levels are antichains of S, so countable; so it has omega1 levels, and the set of nodes s on successor levels, with immediate predecessor s^-, is uncountable. For a rational q the nodes with f(s^-) < q < f(s) are pairwise incomparable: if s < s' then s <= s'^-, so f(s) <= f(s'^-) < q < f(s). One q has uncountably many.
*S cap T0 countable.* A node s of S outside T0 lies in a removed segment with least element r in T0, and r <= s, so r is in S cap T0. So countably many segments meet S. Each is a chain, so meets S in a countable set, as S has no uncountable chain. So S is countable: contradiction.
Hence no Souslin tree survives, and none is added at the end, since a tree of the last model always lies in some V_nu with nu < kappa. QED

## 3. Proposition 26
(i) As 25. For the last sentence: over a new node outside Gamma all longer nodes are outside Gamma, so uncountably many coordinates are free there, and X_Gamma contains a cube, hence convergent sequences. Correct.
(ii) c = aleph2 gives |2^{<omega1}| = aleph2, an increasing union of aleph2 subtrees of size aleph1 closed under restriction. A branch has omega1 nodes, so by regularity of aleph2 it lies in one of them. So 2^aleph1 <= aleph2. The hypothesis holds in the model: each such subtree is inside some Gamma_mu, by the induction of section 2, and sealed there. Correct. So X (c < 2^aleph1) is excluded for this method, not in ZFC.

## 4. Value
`sealed-laver-property-borel` in `values-I.yaml` is set to `checked: true`. It keeps the note INACCESSIBLE CARDINAL and fixes no single row, since E is not decided.

Reading: 04:07:18 to 04:08:31 UTC (`date`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
