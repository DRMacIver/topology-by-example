# Chapter 3: the level of every in-scope item (DECISIONS R16–R19)

Companion to DECISIONS R16–R19, read by the Chapter 3 glossary agents and statement translators. Claims are
paraphrased in our own words; nothing here is book text. Levels:

- **S** set level: `ZFSet.{u}`, `ZFClass.{u}`, class functions `ZFSet.{u} → ZFSet.{u}` (R17–R19);
- **O** Mathlib `Ordinal.{u}` (ordinal arithmetic, initial ordinals, cofinality of ordinals);
- **C** Mathlib `Cardinal.{u}` / `Type u` / `Set α` with Basic's notions (R6);
- **N** plain numbers (`ℕ`, `ℚ`, `ℝ`).

Rule (R16): if replacing the sets in the claim by isomorphic copies keeps it true and meaningful, the item is type
level (O, C, N); if the claim is about which set something is, about classes, or is an axiom / schema / induction /
recursion principle over all sets, it is set level (S). In "Lean shape" `α β` are `ZFSet`s with `.IsOrdinal`
hypotheses unless the level is O; glossary names are those R17 asks for (the glossary agent may choose others and
says so in its doc). **Thin**: the item restates a Mathlib or glossary fact so closely that its Lean file has no
content of its own (listed for the coordinator; not reclassified). **R13**: Mathlib proves it; keep it in the
book's form, proof by the Mathlib lemma.

## A. In-scope statements (72)

| Item | Lvl | Lean shape | Notes |
|---|---|---|---|
| 3.S.russell_paradox | S | `¬ ∃ C : ZFSet, ∀ x, x ∈ C ↔ x ∉ x` | sound for arbitrary sets; proof need not use foundation |
| 3.S.empty_set_unique | S | two sets with no members are equal | **thin** (`ZFSet.ext`, `eq_empty`) |
| 3.S.empty_subset_of_every_set | S | `∀ x : ZFSet, ∅ ⊆ x` | **thin** (`ZFSet.empty_subset`) |
| 3.S.transitive_membership_chain | S | `x.IsTransitive → z ∈ y → y ∈ x → z ∈ x` | **thin** (`IsTransitive.subset_of_mem`) |
| 3.0 | S | `α.IsOrdinal → α = ∅ ∨ ∅ ∈ α` | |
| 3.S.singleton_is_set | S | `∀ x, ∃ s : ZFSet, ∀ y, y ∈ s ↔ y = x` | **thin** (`ZFSet.mem_singleton`); not as "Pairing → …" (R18) |
| 3.S.pairing_examples_ordinals | S | `∅`, `{∅}`, `{∅, {∅}}` are ordinals; `{{∅}}` is not | explicit sets (S7: about these sets) |
| 3.1 | S | `α.IsOrdinal → α ∉ α` | near-thin (`ZFSet.mem_irrefl`); a numbered Fact, keep |
| 3.S.pair_commutes | S | `({x, y} : ZFSet) = {y, x}` | **thin** (ext) |
| 3.S.ordered_pair_characteristic | S | `pair x y = pair x' y' ↔ x = x' ∧ y = y'` | **thin** (= `ZFSet.pair_inj`) |
| 3.S.union_singleton | S | `⋃₀ ({x} : ZFSet) = x` | **thin** (= `ZFSet.sUnion_singleton`) |
| 3.S.empty_inductive | S | `IsInductive (∅ : ZFSet)` | **thin** (vacuous) |
| 3.S.numerals_are_ordinals | S | `succ ∅ = {∅}`, `succ (succ ∅) = {∅, {∅}}`, the next one likewise, each an ordinal; "and so on": `∀ n : ℕ, (ofNat n).IsOrdinal` | |
| 3.2 | S | (a) exclusive trichotomy for ordinal sets; (b) members of ordinals are ordinals; (c) `succ α` is an ordinal; (d) Ω (the class) is transitive, ordered by `∈`, and every non-empty `C : ZFClass` with `C ⊆ Ω` has an `∈`-minimal member | (d) for an arbitrary class: sound (`ZFSet.mem_wf`) |
| 3.S.omega_not_a_set | S | `¬ IsSet Omega` (or `¬ ∃ x, ∀ y, y ∈ x ↔ y.IsOrdinal`) | R13 (`ZFSet.isOrdinal_notCMem_univ`) |
| 3.3 | S | (a) `α ∈ β → succ α ⊆ β`; (b) `α = ⋃₀ α ∨ ∃ β, β.IsOrdinal ∧ α = succ β` | |
| 3.S.omega_construction | S | `ZFSet.omega` contains `∅`, is inductive, is contained in every inductive set containing `∅`, and is the least non-empty limit ordinal | about the named object `ZFSet.omega` (R14); the glossary only proves `omega_eq` |
| 3.4 | S | `C : ZFClass`, `C ⊆ Ω`, closed under `succ`, and every limit `α` (book's sense, **∅ included**) with all members in `C` is in `C` ⟹ `C = Omega` | arbitrary class: sound; **with Mathlib's `IsSuccLimit` it is false** (R18) |
| 3.5 | S | `∀ φ : ZFSet → Prop`, ∈-induction on ordinals (R18 shape) | arbitrary predicate: sound |
| 3.S.equivalence_classes_disjoint | C | Basic: `equivClass S R x = equivClass S R y ∨ Disjoint …` | **thin**: Basic already proves it (`equivClass_eq_or_disjoint`) |
| 3.S.replacement_reformulation | S | `∀ F A, ∃ B, ∀ x ∈ A, F x ∈ B` | **thin/duplicate**: the remainder ("then `F[A]` is a set") is 3.6; equivalence with the schema is META (deferred part) |
| 3.6 | S | `∀ F A, ∃ B, ∀ y, y ∈ B ↔ ∃ x ∈ A, F x = y` | sound; **thin** (`ZFSet.range` over `↥A`); a numbered Fact, keep |
| 3.S.separation_from_replacement | S | for `ψ` and `x`, with the book's `F_ψ` (`{z}` if `ψ z`, else `∅`; LOCAL DEF): `⋃₀ (F_ψ[x]) = x.sep ψ` | not `Replacement → Separation` (idle hypothesis, R18); derivability is the deferred META part |
| 3.7 | S | R18 shape with `restrict` | sound; uniqueness **only on Ω**; definability part deferred META |
| 3.S.ordinal_addition_noncommutative | O | `1 + ω = ω ∧ ω + 1 ≠ ω` | R13 (`one_add_omega0`) |
| 3.S.ordinal_multiplication_noncommutative | O | `2 * ω = ω ∧ ω * 2 = ω + ω ∧ ω + ω ≠ ω` | |
| 3.S.ordinal_exponentiation_example | O | `(2 : Ordinal) ^ ω = ω` | R13 (`opow_omega0`) |
| 3.8 | O | for each of `+`, `*`, `^`: Mathlib's operation is the unique `f : Ordinal → Ordinal → Ordinal` satisfying the book's recursive clauses (glossary clause predicates, limit clause for non-zero limits with `⨆ δ : Set.Iio β, …`) | "well-defined" read as existence + uniqueness of the recursion; without uniqueness it would be vacuous at O. **Coordinator decision (2026-12-05), base 0:** for `+` and `*` state that Mathlib's operation is the unique function satisfying the book's clauses. For exponentiation the book's clauses give `0 ^ λ = 1` at non-zero limit `λ` (the supremum includes `0 ^ 0 = 1`) while Mathlib's `0 ^ λ = 0`, so do NOT claim Mathlib's `^` satisfies the clauses: state (i) there is exactly one function satisfying the book's three clauses, and (ii) it agrees with Mathlib's `^` whenever the base is non-zero. This is the book's operation, not an erratum; log it as a convention. |
| 3.9 | O | `add_assoc`, `mul_assoc` on `Ordinal` | **thin** once `+`, `*` are Mathlib's (the content moved to the glossary's clause bridges); numbered, keep or merge as the coordinator decides |
| 3.10 | S | `G_S ω = TC S` for every `S` (glossary `G_S := transfiniteRec F_S`, `ω` as `ZFSet.omega`) | |
| 3.S.no_infinite_descending | S | `¬ ∃ f : ℕ → ZFSet, ∀ n, f (n+1) ∈ f n` | Lean functions `ℕ → ZFSet` = set sequences (`ℕ` small): sound |
| 3.S.no_self_membership_or_cycles | S | `∀ x, x ∉ x`, and no `f : Fin (n+1) → ZFSet` with `f i ∈ f (i+1)` and `f (last) ∈ f 0` | |
| 3.S.v_alpha_set_by_recursion | S | any `G` with `G α = F_V (restrict G α)` on Ω has `G α = vLevel α` on Ω (`F_V` the glossary's named class function) | "is a set" is automatic in `ZFSet` |
| 3.11 | S | (a) `vLevel α` transitive; (b) `V` transitive (`x ∈ V → ↑x ⊆ V`); (c) `α ∈ β → vLevel α ⊂ vLevel β`; (d) `α ⊆ vLevel α ∧ α ∈ vLevel (succ α)` | R13 for each part (vonNeumann lemmas); keep |
| 3.S.omega_plus_omega_cardinality | O/C | `(ω + ω : Ordinal).card = (ω : Ordinal).card` | |
| 3.S.cardinality_equivalence | C | equinumerosity is reflexive, symmetric, transitive | **thin** (`Equiv.refl/symm/trans`; with `#A = #B` it is equality) |
| 3.S.leq_iff_injection | C | `#A ≤ #B ↔ Nonempty (A ↪ B)` (or via Basic's `CardLE`) | **thin** (`Cardinal.le_def` / Basic's `cardLE_iff`) |
| 3.S.leq_reflexive_antisymmetry | C | `≤` on cardinalities is reflexive and transitive | **thin** (`le_refl`, `le_trans`); its antisymmetry remark is 3.14 |
| 3.13 | C | `A₀ ⊆ A₁ ⊆ A` (`Set α`), `#A = #A₀ → #A = #A₁` | |
| 3.14 | C | `#A ≤ #B → #B ≤ #A → #A = #B` | R13 (`schroeder_bernstein`) |
| 3.S.bernstein_proof | C | the book's sets `A_n`, `B_n`, `D` and map (LOCAL DEFs) give a bijection | left to the reader: a definite claim |
| 3.15 | C | `#ℝ = #(Set ℕ)` | R13 (`mk_real`, `mk_set_nat`); near-thin |
| 3.S.cantor_products | N | Cited (P): every real `> 1` has a unique Cantor product | |
| 3.S.empty_cardinal | S | `scottCard ∅ = {∅}` (and it is a subset of `V_ 1`) | the Scott cardinal is set level by nature |
| 3.17 | C/N | `¬ (Set.univ : Set ℝ).Countable` | R13 (`Cardinal.not_countable_real`) |
| 3.18 | C | `∀ m : Cardinal.{u}, m < 2 ^ m` | R13 (`Cardinal.cantor`) |
| 3.S.arbitrarily_large_cardinals | C | `∀ κ : Cardinal.{u}, ∃ μ, κ < μ` | **thin** (one step from 3.18) |
| 3.19 | S | `α β` ordinal sets, `f : ↥α ≃ ↥β` with `a.1 ∈ b.1 → (f a).1 ∈ (f b).1` ⟹ `α = β` | equality of sets: S (at O it would be trivial) |
| 3.20 | S | `A : ZFSet`, `R` on `↥A` with `IsWellOrder ↥A R` ⟹ `∃! o, o.IsOrdinal ∧ ∃ w : ↥o ≃ ↥A, ∀ a b, a.1 ∈ b.1 ↔ R (w a) (w b)` | uniqueness of a set; bridge to `Ordinal.type` for later use |
| 3.S.wellorder_q_r | N | `<` on `ℚ` and on `ℝ` is linear and dense, hence not a well-order | deferred part (no explicit well-order of ℝ) stays out |
| 3.S.cardinal_examples | O | `(n : Ordinal).IsInitial`, `ω.IsInitial`, `(ω + 1).card = ℵ₀`, `¬ (ω + 1).IsInitial`, and some `α > ω` is initial | "|α| = α" is `α.IsInitial` (R17) |
| 3.S.aleph_small_facts | C | `ℵ_ ω` is the least uncountable limit cardinal; `ℵ_ 1 = succ ℵ₀` is the least uncountable cardinal | |
| 3.S.aleph_all_infinite | C | `ℵ₀ ≤ κ → ∃ α, κ = ℵ_ α` | R13 (Mathlib's aleph is onto the infinite cardinals); near-thin |
| 3.S.cardinals_proper_class | S | `¬ IsSet {x | IsCardinal x}` | arbitrary sets: sound |
| 3.24 | C | commutative semiring laws of `+`, `*` and the three power laws | R13 (`CommSemiring`, `power_add`, `power_mul`, `mul_power`); near-thin |
| 3.25 | C | `ℵ_ α + ℵ_ β = ℵ_ α * ℵ_ β = ℵ_ (max α β) = max (ℵ_ α) (ℵ_ β)`; `ℵ₀ ≤ κ → κ * κ = κ` | `α ∪ β` of ordinal sets is `max` (bridge `toZFSet (max a b) = toZFSet a ∪ toZFSet b`, glossary) |
| 3.26 | C | for `ℵ₀ ≤ κ`: `κ ^ (n+1) = κ`; `#(List κ.ord.ToType) = κ` (Basic's seq is `List`); `κ ^ κ = 2 ^ κ` | |
| 3.S.cofinality_is_cardinal | O | "cf(λ) is a cardinal" | **thin/vacuous**: `Ordinal.cof` is `Cardinal`-valued (as an ordinal: `λ.cof.ord.IsInitial`, `Cardinal.ord_card…`) |
| 3.S.cofinal_sequences | O | from a cofinal family indexed below `cf λ`, the running suprema form an increasing cofinal sequence | Basic's `IsCofinalIn` |
| 3.S.infinite_cardinals_limit | O/C | `ℵ₀ ≤ κ → Order.IsSuccLimit κ.ord` | R13 (`Cardinal.isSuccLimit_ord`); near-thin |
| 3.27 | C | `ℵ₀ ≤ κ → κ < κ ^ κ.ord.cof ∧ κ < (2 ^ κ).ord.cof`; `ℵ₀ < 𝔠.ord.cof` | |
| 3.S.omega_omega_singular | C | `ℵ₀` regular, `ℵ_ ω` singular (Basic's `IsRegularCardinal`, `IsSingularCardinal`) | witness: the family `ℵ_ n` |
| 3.S.cofinality_of_alephs | O/C | non-zero limit `λ`: `(ℵ_ λ).ord.cof = λ.cof` (lift as needed); the three examples | |
| 3.28 | O/C | infinite limit `λ` ⟹ `IsRegularCardinal λ.cof` | R13 (`Cardinal.isRegular_cof`) |
| 3.29 | C | `ℵ₀ ≤ κ → IsRegularCardinal (Order.succ κ)` | R13 (`Cardinal.isRegular_succ`) |
| 3.S.successor_alephs_regular_examples | C | `ℵ_ 1`, `ℵ_ 17`, `ℵ_ (ω + 5)` regular | |
| 3.30 | C | König: `Cardinal.sum κ < Cardinal.prod λ` for `κ i < λ i`, `ι` non-empty | R13 (`Cardinal.sum_lt_prod`) |
| 3.S.euclid_infinitely_many_primes | N | every prime has a larger prime | R13 (`Nat.exists_infinite_primes`) |
| 3.S.foundation_implies_regularity | S | `∀ x : ZFSet, MirimanoffRegular x` (no `∈`-descending sequence from `x`) — the conclusion, not `Foundation → Regularity` (R18) | same content as 3.S.no_infinite_descending in another shape (`hb_dedupe` will not flag it); the converse is the deferred part |
| 3.S.cantor_product_rational | N | Cited (P) | |
| 3.S.cantor_product_sqrt2 | N | Cited (P): the product with `q₀ = 3`, `q_{n+1} = 2q_n² − 1` is `√2` | |
| 3.S.frege_cardinal_proper_class | S | `M.Nonempty → ¬ IsSet {B | Equinumerous B M}` | the empty case is excluded as in the book; sound |

Counts: S 34, O 8, O/C 4, C 20, C/N 1, N 5 (72 items).

## B. Definition ids (104) by glossary part

Part 1 (pp. 46–53, set level), part 2 (pp. 54–65), part 3 (pp. 67–90) as `hb_worklist.py glossary --chapter 3` cuts
them. "Basic" means the notion is already in `Glossary/Basic.lean` at type level (doc entry points there; a
set-level counterpart only where noted).

| Ids | Part | Lvl | Rendering |
|---|---|---|---|
| good_set | 1 | S | `fun x : ZFSet => x ∉ x` (the class of good sets, used only by 3.S.russell_paradox) |
| membership_notation, unique_existence_notation, empty_set_symbol, bounded_quantifiers, subset, proper_subset | 1 | S | Lean's own `∈`, `∃!`, `∅`, `∀ x ∈ y`, `⊆`, `⊂` on `ZFSet` (mathlib; doc entries only) |
| axiom_empty_set, axiom_extensionality, axiom_pairing, axiom_union, axiom_infinity, axiom_schema_separation | 1 | S | `Halbeisen.ZFAx.*` Props, each proved in the glossary (R18) |
| in_minimal, ordered_by_membership, well_ordered_by_membership, transitive_set, ordinal, class_omega | 1 | S | book predicates + `isOrdinal_iff`; `ZFSet.IsTransitive`, `ZFSet.IsOrdinal` (mathlib); `Omega : ZFClass` (class_omega: review's reading, no formula-based second definition) |
| ordered_pair, ordered_triple | 1 | S | `ZFSet.pair` (mathlib); triple `pair x (pair y z)` |
| union, disjoint_and_indexed_union, intersection, big_intersection, set_difference | 1 | S | `∪`, `⋃`/`ZFSet.iUnion`, `∩`, `⋂₀` (non-empty only: junk at `∅`), `\` |
| successor, inductive, successor_notation, successor_limit | 1 | S | `succ`, `IsInductive`, `IsSuccessorOrdinal`, `IsLimitOrdinal` (∅ is a limit) with bridges |
| class | 1 | S | `ZFClass`, `IsSet` |
| natural_numbers, less_than_omega | 1 | S | `ofNat`, `mem_omega_iff`, `ofNat_mem_ofNat`, `omega_eq` (R1's `ℕ` is the type-level face) |
| axiom_power_set | 2 | S | `Halbeisen.ZFAx.PowerSet` |
| cartesian_product, function, function_value, image_restriction, range, surjective, injective, bijective | 2 | C + S | Basic (type level); set level: `ZFSet.prod`, `ZFSet.IsFunc`/`funs`, `IsFunction`, `dom`, `app`, `graph`, `restrict`, image `ZFSet.range` |
| finite, countable | 2 | C | Basic (`IsFiniteBook`/`Set.Finite`, `IsCountableBook`/`Set.Countable`; the review's erratum reading for countable is Basic's) |
| n_fold_cartesian_product, indexed_cartesian_product, n_ary_relation, binary_relation, linear_ordering, well_ordering, well_orderable, equivalence_relation, equivalence_class, set_of_representatives | 2 | C | Basic |
| iterated_power_set | 2 | S | `fun n : ℕ => (ZFSet.powerset)^[n] ZFSet.omega` and the set `ZFSet.range` of it |
| axiom_schema_replacement, replacement_images_are_sets | 2 | S | `ZFAx.Replacement`, `ZFAx.ReplacementStrong` (R18 shapes) |
| class_function | 2 | S | `ZFSet → ZFSet` (doc entry: the reading of R18) |
| sequence, finite_sequences, injective_finite_sequences, n_element_subsets, finite_subsets, countably_infinite_subsets, indexed_product | 2 | C | Basic (`finiteSeqs`, `injFiniteSeqs`, `finSubsets`, `finSets`, `infSubsets`, `Set.pi`); a sequence of length `α` is a function on `Set.Iio α` |
| ordinal_addition, ordinal_multiplication, ordinal_exponentiation | 2 | O | Mathlib `+`, `*`, `^` on `Ordinal` (mathlib) with the book's clauses as proved lemmas and clause predicates for 3.8 |
| transitive_closure | 2 | S | `F_S`, `G_S`, `TC`, `mem_TC` (R17 item 6) |
| axiom_foundation | 2 | S | `ZFAx.Foundation`, proved (`ZFSet.regularity`) |
| cumulative_hierarchy, class_function_cumulative_hierarchy | 2 | S | `vLevel`, `V`, `V = univ`; `F_V` typed (R14) |
| cardinality_equal, cardinal_leq, cardinal_lt | 3 | C | Basic (`Cardinal.mk`, `CardLE`, `<`); set level `Equinumerous` |
| cardinal_number | 3 | S | `scottCard` (Scott's set-cardinal) with `Equinumerous`; type level stays `Cardinal.mk` |
| finite_cardinal, aleph, uncountable, two_power_cardinal | 3 | C | Basic (`IsFiniteCardinal`, `Cardinal.aleph`/`ℵ₀ ≤`, `¬ Countable`, `2 ^ #A`) |
| order_type | 3 | S/O | `ZFSet` order type of a well-order on `↥A` bridged to `Ordinal.type` (3.20 is the item) |
| choice_function, axiom_of_choice, well_ordering_principle | 3 | S / C | `ZFAx.Choice` (set level, uses `funs` and `app`; proved from `ZFSet.choice`); choice function also type level; WOP as a `Prop` (true in Lean) |
| cardinality, cardinal, finite_infinite_cardinal, cardinal_order | 3 | O/C | `(#A).ord`; `Ordinal.IsInitial`; Basic's finite cardinal; order of `Cardinal` (mathlib) |
| successor_operator, successor_limit_cardinal, aleph_indexing | 3 | C | Basic (`Order.succ`, `IsSuccessorCardinal`/`IsLimitCardinal`, `Cardinal.aleph`; review erratum reading: limit clause for non-zero limits) |
| cardinal_addition, cardinal_multiplication, two_power_kappa, continuum, cardinal_power, cardinal_sum, cardinal_product | 3 | C | Basic / Mathlib |
| cofinal, cofinality, regular_singular | 3 | O/C | Basic (`IsCofinalIn`, `Ordinal.cof`, `IsRegularCardinal`, `IsSingularCardinal`) |
| mirimanoff_regular, axiom_regularity | 3 | S | `MirimanoffRegular x := ¬ ∃ f : ℕ → ZFSet, f 0 = x ∧ ∀ n, f (n+1) ∈ f n`; `ZFAx.Regularity` (not proved in the glossary) |
| generalised_continuum_hypothesis | 3 | C | Basic (`GCH`) |

## C. The open flag of the classification review

"Every set lies in some `V_α`" (the ZFC reading of the deferred 3.12): **do not add an item.** It is not a sentence
of the book (F1), Mathlib proves it (`ZFSet.exists_mem_vonNeumann`, `ZFSet.iUnion_vonNeumann`), and the glossary
needs it anyway as the bridge `V = Set.univ` (R17 item 7) and for the Scott cardinal to have no junk value. Its doc
entry says that it is the ZFC content of 3.12.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
