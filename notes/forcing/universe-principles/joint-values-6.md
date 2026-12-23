# Joint values, sixth part: K => L and K => N

Continues `joint-values-1.md`, sections 12 to 15. Letters as there; C is t>aleph1.
**PROVED HERE means: no second reader.** Nothing here is claimed to be new, and the literature was not searched.

## 0. Limits first
* **Both implications are undecided.** No model of K with ~L or ~N was found, and no proof of K => L or K => N.
* **The time asked for (30 minutes on each side) was not reached.** The work was stopped after about 6 minutes, because the project was being wrapped up. These minutes contain all approaches together; they were not timed singly. So there are no entries for the open list.
* K => N was not worked on beyond rereading the notes.
* No rule on the listed letters results, so `values-joint-6.yaml` has empty lists.

## 1. Under t>aleph1 one dichotomy gives both K and L (PROVED HERE)
**(D)** For every P-ideal I of countable subsets of omega1 there is an uncountable B in omega1 such that either all countable subsets of B are in I, or no infinite subset of B is in I.
(D) follows from the P-ideal dichotomy.

**Theorem.** *Assume t>aleph1 and (D). Then K and L hold.*

Used throughout: t = p (Malliaris and Shelah), so p>aleph1, and b>aleph1.

*K.* Suppose that K fails. There are a compact HS space X, points x_a (a<omega1) and open V_a containing x_a, with x_b not in cl V_a for b>a. Let I be the set of countable A such that {b in A : x_b in V_a} is finite for all a. I is a P-ideal, since b>aleph1. Let B be as in (D).
1. If all countable subsets of B are in I, then each V_a contains only finitely many x_b, b in B. So {x_b : b in B} is an uncountable discrete set, and X is not HS.
2. Otherwise let A be a countable subset of B with {x_b : b in A} dense in {x_b : b in B}. *Finitely many V_a contain x_b for almost all b in A.* If not, the sets {b in A : x_b not in V_a}, a<omega1, have the strong finite intersection property, and by p>aleph1 they have an infinite pseudo-intersection, a subset of A which is in I. So the closure of {x_b : b in A} is contained in the union of finitely many cl V_a and a finite set. This union contains only countably many x_b, but it contains x_b for all b in B. Contradiction.

*L.* Suppose that L fails. There are a compact HL space Y, points c_a (a<omega1) and open s_a containing c_a, with cl s_a disjoint from the closure of {c_b : b<a}. Let I be the set of countable A such that {b in A : c_a in s_b} is finite for all a. I is a P-ideal as before. Let B be as in (D).
1. If all countable subsets of B are in I, then a -> {b in B : c_a in s_b} is a set mapping on B with finite values. It has an uncountable free set, which gives an uncountable discrete subset of Y. So Y is not HL.
2. Otherwise, as in 2 above, for each d<omega1 there is a finite F_d such that for every b in B below d some c_a with a in F_d is in s_b. (The finitely many exceptions b are served by c_b.) For uncountably many d the size of F_d is the same number n. Take a uniform ultrafilter on this set of d, and let z_1,...,z_n in Y be the limits of the points of F_d in a fixed enumeration. Then each b in B has some z_i in cl s_b. So one z = z_i is in cl s_b for uncountably many b. The point z is in the closure of {c_a : a<omega1}, and Y is first countable, so z is in the closure of {c_a : a<e} for some e<omega1. For b>e with z in cl s_b this is a contradiction. QED

**What this says about the question.** With t>aleph1, K cannot be obtained in a model of ~L by forcing (D) for all P-ideals on omega1, in particular not by the posets P(I) of `perfect-normality-4.md` 7.3 for all P-ideals: they destroy every compact L-space. In a model of t>aleph1, K and ~L, the ideal of a compact L-space must violate (D), while the ideals of all compact right-separated spaces as above which are HS must be made to satisfy it. This excludes a method, not the model.
For t=aleph1 (cells 1 and 5) step 2 is not available, and the theorem says nothing.

## 2. Realising K with ~L: where it stopped
1. *(PN) and finite free sets.* For a name of a compact S-space take a nice extension with an ultrafilter W containing uncountably many conditions, as in `perfect-normality-16.md` 2.1. W decides a compact right-separated space X_W, and (PN) for the poset of finite free sets would follow from an uncountable free subfamily of the given finite sets in a further nice extension. **Stop:** X_W need not be HS, and to add the free subfamily one needs a poset for X_W which keeps (O^m). This is the original problem again.
2. *Totally proper posets with promises.* Let a condition p, a name E of an uncountable set of objects, and a tuple t of level d be given. If (O^m) is to be kept, one needs an extension of p in the submodel which forces into E an object going to t, and whose new points lie in the prescribed neighbourhood. If this fails for uncountably many d, the failing neighbourhoods give a promise. **Stop:** the promise serves each extension at uncountably many levels d', but nothing says that its object goes to the tuple chosen at one of these d'. This is the stop of `joint-values-1.md` 14.5, not removed.
3. *Is there a reason for the stop?* By section 1 it is a real one for P(I) with arbitrary I, when t>aleph1.

## 3. Proving K => L: where it stopped
For c_a, s_a as in section 1 let x_b in 2^{omega1} be the characteristic function of {a : c_a in s_b}, and X the closure of all x_b. X is compact and the x_b are right-separated in it, so X is not HL. If X were HS, K would fail. **Stop:** limits of the x_b need not come from open sets of Y. For the space K0 of `perfect-normality-9.md` I expect limits which are characteristic functions of the cones of an uncountable antichain of nodes; they would form a discrete set, so that X is not HS (not proved). One would have to choose the s_b so that this does not happen.

## 4. Times (UTC, 23 December 2026, from `date`)
| what | start | end |
|---|---|---|
| reading | 06:28:33 | 06:33:59 |
| sections 1 to 3 together, with some further reading | 06:33:59 | 06:40:02 |

Next: a second reader for section 1; then 2.2 for the ideals of compact S-spaces only; K => N has to be started.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
