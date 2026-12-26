# Universe principles, axioms parcel, round 8: Tr in cells 2B and 6B

Codes, cells and labels as in `axioms.md` to `axioms-6.md`. "Report 8", "Report 10" are `axioms-check-8.md`, `axioms-check-10.md`. PROVED HERE = proof below, no second reader. No claim of novelty is made.

## 0. Result, and errors first

**Tr can be realised in cells 2B and 6B, power T, power S, plain T, plain S (PROVED HERE, over L, relative to the parts of Report 8 named in section 3).** Replace S* by **Silver forcing**, which has the Laver property, and use random forcing at the other stationary set. Since Tr also fails in these rows (section 1), both values occur, and there is nothing to exclude.

Errors and overstatements in earlier reports:
1. Reports 8 and 10 treat "triv(Phi) is not meagre" as what the second step of Theorem T needs. It needs only that triv(Phi) is **dense** (every infinite set has an infinite subset in it): Lemma D below.
2. Report 10, 4.1, *Consequence*: "cells 2, 2B, 6, 6B are out of reach of this method". True with S*; false for 2B, 6B with Silver forcing. Lemma X itself is correct.
3. In Report 8, 4a, the value s = aleph1 of cell 6B rested on a published theorem which I had not read, and on S*. Section 4 has a direct proof.
4. Trap: random forcing is not known here to be row preserving for `tailRows`, and the obvious argument fails (section 4, remark). So s = aleph1 in cell 6B does not follow from the library's statements on Laver and Silver forcing.

## 1. What the data files have (02:57-03:00)

* `values-axioms.yaml`: Tr false in `realised_mathias*`, `realised_laver*` (four rows each: power, plain, T, S), by Lemma 3.2.1 of `axioms.md`; also in the Q rows of both cells. Checked.
* Tr true: no entry for 2B, 6B in any file. The four entries once proposed were withdrawn.

## 2. Lemma D: density suffices (PROVED HERE)

Phi is an automorphism of P(omega)/fin (a lifting of it). triv(Phi) is the ideal of the a such that some one-to-one h_a : a -> omega satisfies Phi(b) =* h_a[b] for all b inside a. "Injection" means a one-to-one partial function from omega to omega.

**Lemma D.** Suppose that every infinite set has an infinite subset in triv(Phi), and that there are countably many injections h_k, k < omega, such that for each a in triv(Phi) some k has h_a almost contained in h_k. Then Phi is trivial.

*Proof.* Let phi be the homeomorphism of omega* with C in phi(p) iff Phi^{-1}(C) in p. Let D_k = dom h_k, and F_k the set of p in omega* with D_k in p and h_k(p) = phi(p). F_k is closed. If a is in triv(Phi) and h_a is almost contained in h_k, then a* is inside F_k.

(1) *The F_k cover omega\*.* Let p be in no F_k. Then for each k there is A_k in p such that Phi(A_k) and h_k[A_k cap D_k] are almost disjoint. Let A be an infinite pseudo-intersection of the A_k, c an infinite subset of A in triv(Phi), and k such that h_c is almost inside h_k. Then Phi(c) =* h_k[c] is infinite and almost contained in both sets. Contradiction.

(2) *Finitely many F_k cover omega\*.* Suppose not. For each n the complement of F_0 cup ... cup F_n is open and not empty. So there is an infinite A_n in triv(Phi) with A_n* disjoint from F_0, ..., F_n. Write e_n for h_{A_n}. For k <= n only finitely many l in A_n have h_k(l) = e_n(l), since an ultrafilter on that set would be in F_k.
Choose points one at a time, each assigned to some n and lying in A_n, so that every n gets infinitely many points. Let A'_n be the set of points assigned to n. When a point a is assigned to n, ask that for k <= n: h_k(a) != e_n(a); and for each earlier point a', assigned to m, and each k <= min(m, n): h_k(a) != e_m(a') and h_k(a') != e_n(a). This excludes finitely many a in A_n, as all these functions are one-to-one.
So for each k the set E_k = union of the e_n[A'_n], n >= k, is disjoint from h_k[union of the A'_n, n >= k].
Let p_n be in A'_n* and p the limit of the p_n along a nonprincipal ultrafilter on omega. Then phi(p) is the limit of the phi(p_n), and e_n[A'_n] is in phi(p_n). So E_k is in phi(p) for each k. If p were in F_k, then h_k[union of the A'_n, n >= k] would be in phi(p) as well. So p is in no F_k, against (1).

(3) *End.* Let F_0, ..., F_n cover. Let p be in omega* and K the set of the k <= n with p in F_k; K is not empty. For k, j in K the injection h_j^{-1} h_k fixes p, so its fixed points form a set in p. So there is A in p on which all h_k, k in K, are defined and equal, with A* disjoint from F_j for the j <= n not in K. Every q in A* is in F_k for some k in K, and h_k does not depend on k in K on A. So phi(q) = h_k(q) for all q in A*, that is, A is in triv(Phi). So the sets a*, a in triv(Phi), are an open cover of omega*. By compactness omega is in the ideal triv(Phi). QED

*Test.* Under CH there are nontrivial automorphisms with triv(Phi) dense, for example those of Theorem U in `axioms-6.md`: triv(Phi) is there a dense ideal without a countable family (h_k). No conflict.

## 3. Theorem T' (PROVED HERE, given 2.1, (E) and Claims 1-3 of Reports 8 and 10)

**Theorem T'.** As Theorem T of Report 8, with **Silver forcing** in place of S* at the stages in E1: let V satisfy CH, let P be a countable-support iteration of length omega2 of proper posets with (E), with the aleph2-chain condition, CH at the stages before omega2 and c = aleph2 at the end; let the iterand be Silver forcing on a stationary set E1 of ordinals of cofinality omega1, and Cohen or random forcing on another such set E2. Then Tr holds in V[G].

*Step 1: triv(Phi) is dense.* Suppose A is infinite and has no infinite subset in triv(Phi). Take xi in E1 in the club of the reflection, with A in W = V[G_xi]. Then the same holds for Phi_xi in W. Repeat 3.3 of Report 8 with all intervals I_n one-point sets. A condition is then a partial function to 2 with infinite complement of its domain, that is, a Silver condition.
Start with a condition f with domain omega minus A. The M-generic f1 extends f, so D = omega minus dom f1 is an infinite subset of A. Choose a inside D with a and D minus a infinite. Claims 1 and 2 hold word for word; S(c), c = D minus a, is Silver forcing on c. Points used again and checked for one-point intervals:
* the filter on M is {f' in M : f' inside x}: if h and f' are compatible and the domain of their union is cofinite, then dom f' minus dom h is infinite, and h can be extended by a value different from that of f';
* f1 cup chi_b is a condition for each b inside a, since D minus a is infinite;
* (E) holds for Silver forcing: Lemma 2 (iii) of Report 8. Silver forcing really is `FinitelyDecisive` (LIBRARY `silver_finitelyDecisive`), unlike S*.

Claim 3: split a into infinitely many infinite sets a_n. The argument there gives n with a_n in triv(Phi_xi). But a_n is an infinite subset of A. Contradiction.

*Step 2: one function.* Take xi in E2 in the club. For each a in triv(Phi_xi), 3.4 of Report 8 up to and including (1) gives a tuple (s, i, i', m), and the injection h belonging to (s, i, i') almost contains h_a. This part does not use that triv is not meagre. There are countably many tuples, and all these h are in W. By elementarity triv(Phi_xi) is dense in W. By Lemma D in W, Phi_xi is trivial; by reflection Phi is trivial. QED

*Why this does not prove too much.* The Silver model, and every iteration in which all iterands have the Laver property, satisfies not Tr. There Step 1 holds and Step 2 has no stage: neither Cohen nor random reals are added. After random reals at stages of cofinality omega1, cov(N) > aleph1 and (Loc) fails, so Lemma 3.2.1 is not applicable either.

## 4. The rows

Ground: L[Add(omega1, omega3)], as in Report 8 (CH, 2^aleph1 = aleph3, a Souslin tree). E1: Silver. E2: random. Cofinally often elsewhere: **Mathias (2B)** or **Laver (6B)**; for the S rows also R = `treePoset`. (E): Lemma 2 of Report 8 for Silver, random, Mathias, R; for Laver, Report 8, 4a (with the harmless repair of Report 10, item 5). All have the isomorphism condition.

* **~R.** Proposition N of Report 8: each iterand has the Laver property (Silver: LIBRARY `supplies_silver_hasLaverProperty`; Mathias, Laver: LIBRARY; R adds no reals) or is random forcing. So cov(M) = aleph1. The defect found by Report 10 was only that S* is not such an iterand.
* **Hu, Me** by the dominating reals; **M** since non(M) >= b (also >= cov(N)).
* **Z.** The proof in Report 8, 4a, is now valid: "Proposition N for the rest of the iteration" applies, as the rest contains no S*. I read it again: the bounds nu_n({x|r(n)}) <= 2^{-n} hold for Laver and Mathias reals r and x outside M; the finite sets 2^{r(n)} are bounded by a function of M[r], as the Laver property requires; the sums of point masses then give g(n) = x|r(n) for finitely many n only.
  For the iteration alternating Laver and random forcing, Borel's conjecture is PUBLISHED (read as a statement): Goldstern, Kellner, Shelah, Wohofsky, arXiv 1112.4424, Remark 2.5. Silver, Mathias and R are not covered there.
* **~D in 2B**: Mathias reals are unsplit. **D in 6B**: Lemma S below.
* **~Pa** since d > aleph1. **X, C2, E, ~TC, BE, ~C, ~Co, ~CT, ~PF** as in the earlier entries (c = aleph2 = b, cov(M) = aleph1, c < 2^aleph1).
* **~O / O.** Silver, random, Mathias (LIBRARY `mathias_souslinDecides`) and Laver forcing keep Souslin trees, with limits by Report 8, section 2, item 9; R destroys them in the S rows.
* **Plain rows** by Proposition C of Report 8 (collapse).

**Lemma S (PROVED HERE).** Under CH, let P be a countable-support iteration of length omega2 as above, each iterand being Silver, random, Laver, Miller forcing or a proper poset without new reals. Then s = aleph1.

*The relation.* For a inside omega let chi be +1 on a and -1 off a. Call a **neutral** over a countable M if for each sequence (nu_k) in M of measures of mass at most 1, nu_k with finite support inside [k, infinity) and rational values, each sigma = +1, -1 and each delta > 0, there are infinitely many k with sigma * (integral of chi by nu_k) <= delta.
A Cohen real over M is neutral: extend a finite condition by the value -sigma on the support of nu_k. If a is neutral over M[G], it splits each infinite x in M[G]: take point masses at points of x, with both sigma. So it is enough that neutrality over M is preserved to M[G] by some M-generic q below each p in M; by CH the aleph1 reals of V then split all reals of V[G].

*Requirements* for a name nu in M, sigma, delta, m: "some nu_k, k >= m, is decided and sigma * integral of chi by nu_k is <= delta".
*Fact.* Each p in M has an extension in M that meets the requirement: let p_j in M decrease from p, p_j deciding nu_k for k <= j. The interpreted sequence is in M; use neutrality, and take p_k. So a requirement is met by one condition of M, and nothing has to be kept in balance. The limits are as in Lemma 2 (vi) of Report 8. No new reals: clear. Silver: the conditions of M which meet a requirement are dense in Silver cap M, so `FinitelyDecisive` applies. Miller: as for (E).

*Random forcing.* q = p. Suppose a positive set C (in V) below p forces that a requirement fails, so sigma * integral of chi by nu_k is > delta on C for all k >= m; let delta < 1 and eta = delta/3. By Lebesgue's density theorem there is a clopen set [s] such that C fills more than 1 - eta/2 of r = p cap [s]; r is in M. Let nubar_k be the mean of nu_k on r, cut to a finite support with an error at most 2^{-k}. This sequence is in M, so for some large k the mean of f = sigma * integral of chi by nu_k on r is less than delta/3.
Since f >= -1, f <= delta has probability at least eta on r (otherwise the mean would exceed delta(1 - eta) - eta >= delta/3). But f > delta on C. Contradiction.

*Laver forcing.* Let p in M have the stem s; p^t is the part above t. For fixed k give t the rank 0 if some condition with stem t below p^t decides nu_k, and otherwise a rank greater than that of infinitely many successors. Each node has a rank, as usual. Complete the values by a mass at the point infinity, and define in M, by recursion on the rank, probability measures Z^t_k on omega cup {infinity}: the decided value at rank 0; else the limit of Z^{t'}_k along an infinite set H_t in M of successors t' of smaller rank.
The measures Z^s_k restricted to omega live on [k, infinity) and form a sequence in M. By neutrality (after small cuts) there is k >= m with sigma * integral of chi by Z^s_k < delta/2, where chi(infinity) = 0.
If t has positive rank, the integrals of the Z^{t'}_k, t' in H_t, differ from that of Z^t_k by an amount tending to 0 and by the integral over a part of Z^{t'}_k whose support moves to infinity. By neutrality, for each error e > 0 infinitely many t' in H_t have sigma * integral at most that of t plus e. Use e = delta 2^{-|t|-3} at the node t and keep these successors only. Ranks decrease, so each branch reaches a node of rank 0, where nu_k is decided and the requirement is met by a member of M with that stem.
So every p in M has an extension with the same stem and a front of nodes above which it is a member of M that meets the requirement. The usual fusion, beginning each front beyond the first splitting level, gives q. QED

*Remark (why not `tailRows`).* Random forcing need not keep "a meets every infinite set of the model": let the random real pick one point x_n from each F_n, |F_n| = 2^n. A set a with one point in each F_n is met only finitely often, almost surely. Such an a can meet all old infinite sets only if it is chosen badly; the averaged relation excludes it.

### Proposed entries (not written to a data file; one author, no second reader)

```yaml
variants:
- {id: tr-silver-cell2B-power-tree, values: '~BN, X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-8.md 2-4 (Theorem T prime): Silver, random and Mathias forcing'}
- {id: tr-silver-cell2B-power-souslin, values: '~BN, X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-8.md 2-4 (Theorem T prime): Silver, random and Mathias forcing and the tree poset R'}
- {id: tr-silver-cell6B-power-tree, values: '~BN, X, D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-8.md 2-4 (Theorem T prime): Silver, random and Laver forcing'}
- {id: tr-silver-cell6B-power-souslin, values: '~BN, X, D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-8.md 2-4 (Theorem T prime): Silver, random and Laver forcing and the tree poset R'}
- {id: tr-collapse-cell2B-plain-tree, values: '~BN, ~X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'collapse of the model of tr-silver-cell2B-power-tree: axioms-check-8.md 4, Proposition C; PowerCollapse'}
- {id: tr-collapse-cell2B-plain-souslin, values: '~BN, ~X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'collapse of the model of tr-silver-cell2B-power-souslin: axioms-check-8.md 4, Proposition C; PowerCollapse'}
- {id: tr-collapse-cell6B-plain-tree, values: '~BN, ~X, D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'collapse of the model of tr-silver-cell6B-power-tree: axioms-check-8.md 4, Proposition C; PowerCollapse'}
- {id: tr-collapse-cell6B-plain-souslin, values: '~BN, ~X, D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'collapse of the model of tr-silver-cell6B-power-souslin: axioms-check-8.md 4, Proposition C; PowerCollapse'}
```

## 5. The other questions of the commission

* **Laver or Mathias forcing in place of S\*.** *Published:* in the Mathias model every automorphism is trivial on some infinite set (Brian and Dow, arXiv 2601.19999, Theorem 4.1; proof read), and the same for the Sacks model (Shelah and Steprans, quoted there). Their proof uses results of Shelah and Spinas special to the pure Mathias iteration, so it would have to be redone with random forcing. In both the Laver and the Mathias model there are nontrivial automorphisms (same paper, Corollaries 3.4 to 3.6; our Lemma 3.2.1). I found no statement on somewhere triviality in the Laver model. None of this is needed.
* **Bounded blocks.** One-point blocks suffice, because of Lemma D.
* **Exclusion.** Not possible in the four row types, by section 4. What the known methods give:
  - Lemma 3.2.1 / LB / the diamond of Brian and Dow need slaloms of the ground model, that is, the Laver property of the *whole* iteration; one random real at cofinally many stages destroys it, while Borel's conjecture survives.
  - Theorem U needs a P-point with a base of size aleph1. This fails when cov(N) > aleph1, since then every ultrafilter base has more than aleph1 members.
  - Borel's conjecture itself gives neither a slalom family nor a P-point of small character. In the new models cov(N) = aleph2.
  - The Q rows of 2B and 6B (where 2^aleph1 = c) are not covered: only Tr false is known there. Theorem T' does not apply, as the Q-set posets are not known to have (E).

## 6. What a reader should attack first

1. Lemma D, (2): the choice of the points and the use of all n >= k.
2. Step 2 of Theorem T': that (1) of Report 8, 3.4 holds for each a in triv without any assumption on category.
3. Proposition N for the tail after a Laver or Mathias stage, with random and Silver iterands.
4. Lemma S for Laver forcing (cell 6B only).

*Leads, not attempted.* Theorem T' gives shorter proofs of cells 9 and 11 (Silver has the Laver property, so Proposition N gives cov(M) = aleph1 at once; Lemma S gives s in cell 9). For cell 4 one still needs (N) for the forcing with big families. Cells 2 and 6 need b > aleph1 = cov(M) with an uncountable strong measure zero set, so other dominating reals.

## 7. Log (UTC, 23 December 2026, from `date`)

* 02:57:03-03:00:10 data files, axioms-6.md, axioms.md 3.2-3.3.
* 03:00:10-03:02:31 *Realise:* two web searches; Brian-Dow section 4, GKSW 1112.4424, Reports 8 and 10 read again; Lemma D, Theorem T'.
* 03:02:31-03:04:05 *Realise:* values; the trap with `tailRows`; library searches; Lemma S.
* 03:04:05-03:05:18 *Realise / Exclude:* re-reading of the steps, the list of exclusion methods in section 5, writing.

The asked 30 minutes per side were **not** used: the realising side ended with a proof after about ten minutes, and that proof makes the excluding side impossible. The excluding side had only the check in section 5, a few minutes.

## 8. Sources and tools

Read in part: arXiv 2601.19999 (section 4, statements of section 3), arXiv 1112.4424 (sections 1, 2). Library statements were read, not rebuilt. No Lean build, lint or test was run. No data file was changed.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
