# (PN) at nonzero limit stages: notebook

Task: `hlim` of `exists_centred_companions` (`CentredBook.lean`). Source: `perfect-normality-16.md`, 1.3.

## Paper proof
**Claim.** Let `Nice` be any class of models, B a finite-support iteration in M, a <= w2 a nonzero limit, and let P_b have (PN) for `Nice`
for all b < a. Then P_a has (PN) for `Nice`.

Proof. Let f : w1 -> P_a and I in M be given, I unbounded in w1.
1. In M put d(i) = dom f(i), a finite subset of a, for i in I. I is uncountable in M. The Delta-system lemma in M gives an uncountable
   U in M, U a subset of I, and a finite r with d(i) & d(j) = r for i != j in U. (If uncountably many d(i) agree, r is this set.
   This is the case that covers cofinality w and cofinality > w1, so there is no case distinction.) U is unbounded in w1.
2. a is a limit != 0 and r is a finite subset of a, so there is b < a with r a subset of b.
3. In M put f'(i) = f(i)|b for all i in w1, a function w1 -> P_b.
4. (PN) for P_b, applied to f' and U, gives N in `Nice` and J in N, J a subset of U, unbounded in w1 of N, such that each finite part of
   {f'(i) : i in J} has a lower bound in P_b. The same N and J serve for P_a: J is a subset of I.
5. Let F be a finite subset of J and q0 in P_b below f(i)|b for i in F. For i != j in F the supports of f(i), f(j) meet inside r, so inside b.
   So q0 together with the parts of the f(i) from b on is a condition q of P_a (one value at each place), q|b = q0, and q <= f(i) for each i in F:
   below b by the choice of q0; at a place g >= b of the support of f(i) the values are equal, and each condition forces x <= x. QED

**Check.** (i) The step uses nothing about `Nice`: neither M in N nor the same w1. (ii) F is a finite set in the universe; it need not be known that
{f(i) : i in F} is in N or M, but the union in 5 is finite, so it is in M (the library does it by induction on the number of conditions).
(iii) The index set is thinned in M, before N is chosen; (PN) allows arbitrary unbounded index sets in M, so nothing is reindexed.
(iv) Coordinates whose name is not good have the trivial order in the library; "x <= x" is then trivially satisfied.
(v) b = 0 is possible if the supports are disjoint; then (PN) for P_0 is used, which is among the hypotheses.

## Lean (`lean/TopologyByExample/Wip/PnRows4/Limit.lean`, compiled with `--wfail`)
| step | declaration |
|---|---|
| 1, 2 | `exists_thin` (`exists_uncountable_delta_subset`, `b3_exists_bound_fin_limit`) |
| 3 | `exists_restrict` |
| 5 | `exists_common` (`Filling.fsIter_exists_common`) |
| claim | `HasCentred.limit`, for an arbitrary class `Nice` and all books |
| use | `exists_centred_companions_of_succ`: `exists_centred_companions` without `hlim` |

## sigma-centred iterands (16, 1.4)
**Claim.** Let P_a have (PN) and let P_a force that the relation R at a is a sigma-centred order on w1. Then P_(a+1) has (PN).

Proof. Let f : w1 -> P_(a+1) and I be given, f(i) = (p_i, x_i). In M there is a name E of a colouring w1 -> w whose finite one-coloured sets have lower
bounds (`Colours`). Choose p'_i <= p_i and n_i in w with p'_i |- E(x_i) = n_i, in M. One n has n_i = n for unboundedly many i in I; call this set I'.
(PN) for P_a, applied to p' and I', gives N and J. If F is a finite subset of J and q <= p'_i for i in F, then q forces that the x_i, i in F, have a common lower
bound; some q' <= q decides it, say z. Then (q', z) is below f(i) for all i in F. QED

## The book
At a stage a with the listed relation S: if S is a sigma-centred order with colouring in M[K], the iterand is S; otherwise it satisfies Theta (`IsTask`). Each condition has an extension
which decides the case (`exists_decides`), so a45b's `exists_next_of_dense` gives one iterand for all K. In the last model:
- *MA(sigma-centred):* Q of size <= w1 is described by an order l on w1, with a colouring from its countable cover. Names of l, the dense sets and the colouring are in a stage; l is listed
  later, and is a sigma-centred order there, so the iterand is l. Its generic filter meets the dense sets.
- *No Souslin trees:* Theta = `Destroys`. A binary Souslin tree gives an index tree on w1 (one node for each height, `exists_indexTree`). The elements with bounded sets of successors are
  bounded by some g (their minimal elements are an antichain, so countable). Make g a chain below all others: a Souslin order S with unbounded sets of successors. S is in a stage and is
  listed later; it is a Souslin order there (the property goes down to smaller models with the same w1) and is not reflexive, so it is not a sigma-centred order. The iterand destroys it.

| step | declaration |
|---|---|
| names of colourings, of iterands | `exists_colours_name`, `exists_centred_name` (`CentredOrder.lean`) |
| 1.4 | `HasCentred.next_of_centredOrder`, `exists_next_centred` (`CentredStep.lean`) |
| the book for any Theta | `exists_row_book` (`RowBook.lean`) |
| MA(sigma-centred), 2^w = 2^w1 = w2 | `martinAxiom_of_centred_book` (`RowMartin.lean`) |
| the Souslin order of a tree | `exists_souslinOrder` (`SouslinCode.lean`) |
| no Souslin trees | `not_existsBinarySouslinTreeIn_of_destroys`, `exists_row_iteration` (`RowSouslin.lean`) |
| with a45b's `exists_next_destroys` | `exists_row_of_isThinning` (`Row.lean`) |

Left: `IsThinning M (NodeClass M S)` (part 5b, a45b) and the ground model (part 9). All files compiled with `--wfail`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Task 3 (Wip/PnRows5), 23 Dec 2026, last build with --wfail before 06:36:15 UTC
Kinds, KindBook, QSet, Values, Martin, Rows: built, no sorry. The three row theorems in Rows.lean take the hypothesis `Thins` (part 5b).
Next: when `isThinning_nodeClass` is proved, prove `Thins` from it (same hypotheses) and remove the hypothesis from the three theorems.
