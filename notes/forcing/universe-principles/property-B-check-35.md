# Referee report on `property-B-13.md`, sections 8 and 9

[13] = `property-B-13.md`. Read: sections 0-3 and 5 of [13] for the setting (sections 0-4 were confirmed in `property-B-check-29.md`), 8 and 9 in full; `perfect-normality-2.md` = pn-2, sections 1, 2, with the entries of `perfect-normality-check-4.md` on 1.1-1.3 and 2.3; Lean, definition and statements only: `Forcing/OstaszewskiModels/Guess` (`EscapingGuess`). No build, no literature: the theorems 4.7 and 6.6 of Moore, Hrusak and Dzamonja (MHD) are used as [13] quotes them. "PROVED HERE" = my proof, no second reader.

**Result.** Theorem 3 (8.2) stands: (E) and a Souslin tree refute SA. (a) is true, but the theorem does not need it. (E) is a consequence of the recorded principle EG, which gives a natural rule. 9.1 stands. **8.5 has a real gap** at limit stages, so its conclusion "a refutation by a sequence with s > aleph1 needs a space of length omega2" is not proved.

## 0. Errors, most serious first
1. **8.5, limits:** "at limits use the hypothesis on countable sequences" does not work. The coordinates of the thread are the limits of the f_{x|c} along a, and a is not in W_b. The hypothesis is about sequences that are *in* W_b; the thread x|c, c a limit, is a countable sequence of members of W_b and may be new. Then f_{x|c} need not be in W_b, and a may be split by it. Repair under a stronger hypothesis: section 5.
2. **8.3, diamond(bs) => (E):** the sets H_n = A_{u(n)} u {0,...,u(n)} need not be strictly increasing. Repair: section 3.
3. **8.2 (a):** the closures of the W(q_k,e_k) must be disjoint in the countable image, not only in R_c. True, but it needs a sentence (section 1).

## 1. 8.2 (a), the local form: CORRECT, with two remarks
* *Continuity.* y -> v_{c'}(y) is the composition of the restriction to K_{c'+} with the map (x|c',m) -> m, y -> f_{x|c'}(y). The latter is continuous by the definition of the resolution, at the points (x|c',m) and at all others.
* *Fibres.* On A(c'',t): v_{c'} = x(c') for c' < c'', and v_{c''} = t. For c' > c'' v_{c'}(y) = f_{x|c'}(y) has to be constant on A(c'',t). This holds by induction, and only because f_{x|c'} is itself a function of the image at c'. So the statement on fibres belongs to the recursion; it is false for an arbitrary choice of the f_x.
* *Claim of 3.1 in the image.* Closures of saturated sets can grow when one passes to the image. Let a point of the image be in the closure of the images of W(q_i,e_i) and W(q_k,e_k). By compactness there are z, z' in its fibre such that z is in the closure of W(q_i,e_i) and z' in that of W(q_k,e_k). 2.2 describes z and z' only by c'' = D(x,z) and z(c''), and these are the same for both. So the proof of the Claim applies to the pair z, z'.
* **(a) is not needed for Theorem 3.** The theorem speaks of one universe. There one can choose, for each x in R_c, any continuous f_x on K_c \ {x} with (F1), (F2), (P): take the D_k clopen in K_c. R_c is closed in K_c, so all closed sets of section 3 lie in R_c, and the extension over the integers is free. (a) is needed only if R is to be the same definition in several universes.

## 2. 8.2 (b), (c), (d): CORRECT
* *Base at x.* The sets {m > max(H_n n omega)} n (the intersection of the U(x,c',V_n(x(c'))), c' in H_n n Lim), taken with the points of R_c that satisfy the same conditions, are clopen and decrease. Their intersection is {x}: a point y of R_c \ {x} has v_{c''}(y) = y(c''), not x(c''), at c'' = D(x,y); an integer is excluded by H_n n omega -> omega. By compactness they form a base at x. This uses that c is the union of the H_n, and no local form.
* *Finitely many changes in each compact piece.* D_k is compact and misses x, so it misses these sets for n >= n_k. For n < n_k there are at most h(n) integers. So E_0 u E_1 meets D_k in a finite set of isolated points. Each y in R_c \ {x} is in some open D_k, so it has a neighbourhood without changed points, and f_x stays continuous **at every other point**. Values on R_c do not change; (F1), (F2), (P) concern R_c only.
* *Disjointness.* h(n) is in H_{n+1}, so the intervals (max(H_n n omega), h(n)] are disjoint, and E_0, E_1 are disjoint.
* *(d).* phi(H) is a finite number for *each* finite H, since b converges to x and the conditions on m define a neighbourhood of x in K; v_{c'}(m) depends on x|c' only, so phi is defined from b and x before i is known. No circle: (E) quantifies over all phi after the H, h, r have been fixed, and the f_x depend on H, h, r only. For n with phi(H_n) <= h(n) the number phi(H_n) is in b and in the set of n. One must use V_{|H_n|} in (b), as the text says. Infinitely many n of each colour give infinitely many different members of b in E_0 and in E_1. So f_{x|i} has the limits * and a node along b.
* *(c).* R with the subspace topology of K is the space of section 1. Right.
* No CH is used, and T enters only through Theorem 1.

## 3. The corollaries 8.3
* **EG => (E) (PROVED HERE).** EG (`EscapingGuess`): sets H(d,n), increasing in n, and a : N -> N, such that for every F from finite sets to finite sets of countable ordinals there is d such that d is the union of the H(d,n) and, for each l, F(H(d,n)) is contained in H(d,n+1) for infinitely many n with a(n) = l. Put h(n) = max(H(d,n+1) n omega) (0 if this is empty), r(n) = 1 if a(n) = 1, and 0 otherwise. Given phi, apply EG to F(H) = {phi(H), 0} u {y + omega : y in H}. Then d is not 0 and is closed under y -> y + omega, so it is a limit of limits; and phi(H_n) <= h(n) for infinitely many n of each colour. The H_n increase only weakly, but their union is infinite, and 8.2 needs no more (for h(n) = 0 the interval is empty). QED
  **So the rule EG, ~O => ~SA holds.** Entered in `values-B.yaml`. The converse (E) => EG is not claimed.
* *diamond(bs) => (E): CORRECT AFTER REPAIR.* Enumerate i such that the integer k has place 2k+1 and the ordinals >= omega have the even places. Then the integers in H_n are exactly 0,...,u(n), so u(n+1) is new in H_{n+1}. The coding of phi by f : omega1 -> 2 such that f|i gives phi on the finite subsets of i for a club of i, and the computation of p from f|i and a fixed enumeration of i, are Borel for each i. As p does not decrease and |A_{u(n)}| = u(n), phi(H_n) <= p(u(n)) < u(n+1). Right.
* *The value of bs, and "below non(M)":* for given p the good (u,r) are comeager; right. From a dominating function g one gets u(n+1) = g(u(n)) and r = parity; so bs is below d in the Tukey order, which the text uses for diamond(d) without saying it. Right.
* *diamond(non(M)) alone; iterations as in MHD 6.6:* right, given the quoted theorems.
* *Bookkeeping form.* For phi in W take N in V with a name of phi. d = N n omega1 escapes N, as V has diamond* (no condition on N), and Lemma 1.1 of pn-2 gives a generic condition which forces that d escapes N[G] with parity. For F(s|n) = {phi(H_n)} this is phi(H_n) in H_{n+1}. So (E) holds in W. Right.
* *The rows.* pn-2 2.3: cell 12 uses Q_Y and the partition posets; cell 11 also wide trees; cell 7 Q_Y, Cohen forcing and wide trees. All of them keep the guess *with parity* (pn-2 1.3, 2.1; confirmed in `perfect-normality-check-4.md`), and the tree by 2.2. The iteration of `joint-values-1.md`, section 4, keeps it in all classes. **~SA holds in these four models.** For cell 3 of pn-2 2.3 the big families keep the guess without parity only, and s > aleph1; nothing follows, as [13] says.

## 4. 9.1: CORRECT
* *Extension.* For i_j in (g,g'] and H = H^{i_j}_n the number n is determined by i_j and H, so only finitely many h_{i_j}(n), j <= |H|, have to be exceeded. The union of the H^{i_j}_n is not contained in g, so almost all of them are not yet decided. For i <= g nothing changes. Finitely many prescribed values do no harm.
* *Total properness.* The point is that H^i is not in N. At step k only the finitely many H^i_n contained in e = N' n omega1 < i matter; this finite list with the finitely many h_i(n) is in N', although H^i is not. The extension p' of p_k that gives these the prescribed values, and the condition in D below it, are in N', so their domains are the finite subsets of an ordinal < e, and every H^i_n decided in this step is on the list. Only the H^i_n contained in g_0, finitely many, may have bad values. So the union satisfies the clause for i, and for smaller limits of limits because some p_k decides them. It is a condition below all p_k. Right. (Choose the models N' such that each member of i is in the domain in the end; this is density.)
* *The tree.* Let D in N be dense open in T x P, t in T of level i. The set of the y such that (y,p'') is in D for some p'' below the condition p' with prescribed values is dense and in N'. By elementarity and since T is Souslin, t|e meets it. All t of level i are served in turn. So P forces each name of a maximal antichain in N to be bounded by i. Right.
* *Iteration.* Size aleph1 under CH; aleph2-chain condition; the Sacks property is kept, so cof(N) = aleph1; c = aleph2 by the Sacks reals. Countable-support iteration of proper posets that keep T Souslin keeps it Souslin (standard, quoted from memory by both of us). A triple (H,h,r) has size aleph1, so it is in an intermediate model and is defeated by a generic phi; the colours are not needed. Right.
* *What it shows.* In this model EG fails too, by section 3. Whether SA holds there is not decided, as [13] says.
* 9.2, 9.3: leads and stops; I found no false claim in them, but did not referee them as proofs.

## 5. 8.5: GAP; a weaker statement that holds (PROVED HERE)
*Suppose that for stationarily many b of cofinality omega1 there is an ultrafilter U of W_b, U in W_b, with an infinite pseudo-intersection a in W. Then omega has a convergent subsequence in each K as in 8.5.*
*Proof.* Let F be the function x|c -> f_{x|c}|omega. By the chain condition and the hypothesis on countable sequences, for a club of b of cofinality omega1 the restriction of F to the threads in W_b is in W_b and has values there. In W_b define by recursion x(c) = the limit of f_{x|c}|omega along U. This is a recursion in W_b, so x|c is in W_b for all c < omega1, limits included. As a is almost contained in each member of U, it converges to x|c for each c: at successors by the choice of x(c), at limits since the topology comes from earlier stages. QED
An unsplit a alone defines an ultrafilter of W_b that is in general not in W_b. So for cells 3 and 4 the claim holds where the iteration fills ultrafilters of the intermediate models (exact ultrafilter posets), and is not proved for posets such as big families. The sentence in the table of 8.4 "nothing: s > aleph1, so (E) fails" is right; "see 8.5" is not an additional reason until this is repaired.

## 6. Verdicts and values
| Item | Verdict |
|---|---|
| 8.1, 8.2 (a)-(d), Theorem 3 | CORRECT |
| 8.3 | CORRECT AFTER REPAIR (enumeration in diamond(bs) => (E)) |
| 8.4, rows 7, 11, 12 with a Q-set and T | CORRECT: ~SA |
| 8.5 | GAP at limits; weaker form in section 5 |
| 9.1 | CORRECT |

*Entered, `checked: true`:* ~SA in `guess-qset-narrow-tree` (7), `guess-qset-no-partition-uniformity-tree` (11), `guess-qset-no-partition-tree` (12) in `values-perfect-normality.yaml`, and in `uniformised-tower-guess-12-tree` in `values-joint-1.yaml`; the rule `EG, ~O => ~SA` in `values-B.yaml`. *Reservation:* the step EG => (E) is mine and has no second reader; the four values do not use it.
*Test:* code of `tools/universe_rows.py`, levels checked and paper, all entries of all values files, scratch copy and then the real files: no contradiction, ids unique.

Session: start 06:16:50 UTC, test on the scratch copy done 06:22:59 UTC, 23 December 2026; the writing came after.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
