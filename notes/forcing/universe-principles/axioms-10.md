# Universe principles, axioms parcel, round 10: cell 6 without a Q-set

Cell 6: s = cov(M) = aleph1 < b, non-Borel (an uncountable strong measure zero (smz) set). Four rows: power and plain, with and without a Souslin tree.
LEAN = proved in the library or in Wip; PROVED HERE = proof below, one author; SKETCH = not a proof.

## 0. Errors and results first
1. The library's models of the four rows do not localise. LB *fails* in all of them, and in every universe with cov(N) = c > aleph1. So (a) is negative, and gives no value of Tr there.
2. New ZFC facts, LEAN (`Wip/PartitionLocalization/StrongMeasureZeroLocalized.lean`): LB implies cov(N) = aleph1; so the rule `LB, NE => BN`. If LB and b > aleph1, every smz set is localised almost everywhere, not only infinitely often (section 2).
3. Al fails in models of all four rows (section 3), by existing Lean theorems. Al true is open.
4. (b) is not done. Section 4 has the requirement such a poset must meet, a candidate, and the step which is not proved.

## 1. (a) The library's models (started 03:15:00, settled 03:23)
| Row | Theorem | Construction |
|---|---|---|
| plain, tree | `realised_random_bounding` | aleph2 random reals over a model of MA(sigma-centred), b = c = aleph2, with a Souslin pair |
| power, tree | `realised_random_bounding_power` | aleph2 random reals over a finite-support iteration with b > aleph1 and 2^aleph1 > c in which every set of size aleph1 is smz |
| plain, no tree | `realised_random_martin` | aleph2 random reals over MA(aleph1) |
| power, no tree | `realised_random_martin_power` | kappa > aleph2 random reals over MA(aleph1); here c > aleph2 |

So b > aleph1 comes from the ground model (a form of MA in three rows, a finite-support iteration of sigma-centred posets, `exists_ctm_model7b_predicts`, in the power row with a tree), so *with* Cohen reals; the last step, random forcing, is bounding (b and the smz sets stay) and lowers s and cov(M) to aleph1. There is no countable-support iterand.
*LB fails.* cov(N) = c in all four (LEAN, `Wip/FiniteSupportAlpha/RandomRows.lean`, statements read). LB gives aleph1 slaloms S_xi of width w below a bound b with every function below b captured everywhere by some S_xi. For the product of the uniform measures on [0, b(n)] the functions captured by one S_xi form a null set, since w(n)/b(n) <= 1/2 for large n. So aleph1 null sets cover, and cov(N) = aleph1 < c.
*Consequence.* Tr is not reached by LB in these models; it is the question on the random model left in `axioms-4.md` 4.

## 2. A ZFC consequence of LB and b > aleph1 (LEAN)
**Theorem.** *Let S_xi (xi < omega1) and b be as in LB, and b > aleph1 (the bounding number). Let X be smz, and let f_n : 2^omega -> [0, b(n)] depend on finitely many bits. Then there is one xi such that for every x in X, f_n(x) is in S_xi(n) for all but finitely many n.*
Proof. Otherwise for each xi some x_xi in X has f_n(x_xi) outside S_xi(n) infinitely often. These are aleph1 < b tasks, so by `exists_diagonal_guess` there are an interval partition and one point c_j per interval such that for every xi, infinitely many intervals j contain an n with f_n(c_j) outside S_xi(n). Put h(n) = f_n(c_j) for n in the j-th interval. Then h is below the bound, so h is in S_xi everywhere for some xi. Contradiction. QED
No restriction on |X|. Taking f_n(x) = x|m_n with 2^(m_n) <= b(n): X is a countable union of sets each with at most w(n) strings of length m_n.
With BL in place of LB this holds for every sequence m_n, with one width w.
*Meaning for (b).* An iteration giving LB in cell 6 must make X thin along each new fast real d in this strong sense. Catching each x infinitely often is not enough as a design aim. This fits the obstruction in `notes/forcing/open-cell-obstructions.md`: after a Laver or Mathias step only countably many ground reals are caught by lists along d, so d and the lists must be added together.

## 3. (c) Al
* Plain and power with a tree, plain without a tree: C2 and NE hold (`realised_random_bounding_nullCovering`, `..._bounding_power_nullCovering`, `realised_random_martin_nullCovering`, LEAN in Wip), so `C2, NE => ~Al` applies.
* Power without a tree: c > aleph2, so neither C2 nor BE is available. `realised_random_martin_power_nullCovering` gives NE and non(N) = aleph1, and `NE, NU => ~Al` (`NE_and_NU_imp_not_Al`, LEAN in Wip) applies.
* So Al has the value *false* in all four rows, once those Wip files are integrated. It agrees with the paper values in `values-menger-alpha.yaml`.
* No rule gives Al true: `SH, Hu => Al` needs SH, which fails in the four models. When c = aleph2, a model of cell 6 with Al needs cov(N) = aleph1, so not these models (`menger-alpha-5.md`, side 2).

## 4. (b) A localising, dominating poset which keeps X: SKETCH, not a proof
*What fails, PROVED in the notes cited.* (i) Laver or Mathias forcing followed by lists: the obstruction note. (ii) Trees whose edges carry lists, every tuple of points of X being available at every node of large norm: this adds a Cohen real, since after the current output is known one can still pick a point of X coding a reply.
*Candidate.* Laver trees whose edges t -> t^a carry finite lists L(t,a) of strings, with for each node t a family Z(t) of finite subsets of X such that each z in Z(t) is caught by L(t,a) for infinitely many a. Require only that for each finite F in X, along every branch F is in Z(t) from some node on. So (ii) does not apply directly: at a given node a condition may drop points of X.
*What this would use.* Suppose X is localised in the stage model as in section 2, for every bound and width. At a node t, if the values c(a) decided above the successors t^a are read from the lists, one slalom Sigma_t captures them for each z beyond some n_z. Keep in Z(t) the z with n_z <= n_t, and let n_t tend to infinity along branches. Then a name h below a ground bound would satisfy h(n) in the union of the Sigma_t with n_t <= n, finitely many t, as in the proof of the Laver property for Laver forcing.
*Steps not proved.*
1. Pure decision at each successor t^a of finitely many values. It is available at one node by letting Z collapse there, but the fusion does it at every node, and then a point of X can be dropped along a whole branch. One needs to guess, for each a, a value which is the right one for each x in X at infinitely many a. The values depend on x in a way which need not be continuous, so this asks for a Rothberger property of X for Borel covers.
2. Such an X in the ground (CH), and the preservation of both properties of X (localised, and Rothberger for Borel covers) by one step and at limits of countable cofinality.
3. s = aleph1, cov(M) = aleph1 and the Souslin tree for this poset. (cov(M) = aleph1 would follow from LB.)
*The ccc route.* Replace the random reals in section 1 by a ccc bounding poset adding slaloms which catch ground functions. PROVED HERE: a single slalom generic for a probability measure on slaloms cannot catch every ground h below b, as for each n some value is caught with probability at most w(n)/b(n). So a measure algebra with product-type slaloms does not do it. No other ccc poset was tried.

## 5. Log (UTC, 23 December 2026, from `date`)
| Work | Start | End |
|---|---|---|
| (a), with (c) and the reading of the notes | 03:15:00 | 03:23:16 |
| Lean for sections 1 and 2 | 03:23:16 | 03:25:00 |
| (b), thought in the same interval as (a) and the Lean; not timed separately | | Wed Dec 23 03:25:32 UTC 2026 |

No literature search was made in this round. (b) is unfinished work, not a candidate for the open-problem list.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
