/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen glossary, Chapter 14: Martin's Axiom

This file gives the glossary of Chapter 14. It defines the vocabulary of forcing posets (partial
orders in which larger elements are stronger), the notions built on them (compatibility, antichains,
dense and open sets, filters, generic filters, chain conditions), the poset of finite partial
functions, and the statements Martin's Axiom and MA(κ) together with their variants MA(PP). It also
defines the two named objects of the chapter's examples and exercises, the magic sets and the
Whitehead groups.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A colouring `[S]^n → r` is a total function on `Finset`s with values in `Fin r`. The
  members of `P(ω)` are `Set ℕ`.
* A forcing poset is a type `P` with a `Preorder` instance. The order is the forcing order: `p ≤ q`
  says that `q` is stronger than `p` (`q` extends `p`). The order is only a preorder, not necessarily
  antisymmetric. The notions of Chapter 6 are reused with the relation `(· ≤ ·)`, which the
  chapter's order makes the same notion (`Halbeisen.Compatible`, `Halbeisen.IsForcingAntichain`).
* Compatibility: `p₁` and `p₂` are compatible when some `q` lies above both. Incompatibility is its
  negation (`Halbeisen.Incompatible`).
* An antichain is a set whose distinct members are pairwise incompatible. This is not Mathlib's
  `IsAntichain`, which asks for pairwise incomparability.
* Open means upwards closed (Mathlib's `IsUpperSet`); downwards closed means `IsLowerSet`; dense means
  `IsCofinal`.
* A poset filter (`IsPosetFilter`) is a nonempty set that is directed upwards and downwards closed.
  Its bridge to Mathlib's `Order.IsIdeal` is `isPosetFilter_iff_isIdeal`. This is the reverse of the
  filter order of Chapter 6, and it is not Mathlib's `Filter`.
* "Countable" means finite or countably infinite (`Set.Countable`, `Countable`).
* `𝔠` is `Cardinal.continuum.{0}`. A family of subsets of a poset `P : Type` is a `Set (Set P)`, and
  its cardinality is a `Cardinal.{0}` as well, so the clauses "fewer than 𝔠" and "at most κ" compare
  cardinals of one universe.
* Posets in MA and MA(κ) live in `Type`. The general notions are universe polymorphic.
* The posets in MA, MA(κ) and MA(PP) are nonempty (`[Nonempty P]`). The book's posets always are, and
  without this clause each statement would fail for the empty poset and the empty family, since a filter
  is nonempty. `FnPoset I J` has the empty function as an `Inhabited` instance, so later statements get
  the clause for free there. `maκ_aleph0` (MA(ω), provable outright, as the book remarks) checks that the
  definitions are not vacuous.
* MA is the statement MA(ccc) (`MA`), an ordinary definition and never a global hypothesis. MA(κ) is
  `MAκ` for an arbitrary cardinal κ, and MA(PP) is `MAProp` for a property of posets.
* The chapter's families of dense sets are open and dense. This is a hypothesis of MA, MA(κ) and
  MA(PP) and not a clause of `IsGenericFilter`; see the dropped-conditions list for the notion
  `IsGenericFilter`.
* `Fn(I, J)` is `FnPoset I J`: a finite partial function is a map `I → Option J` with finitely many
  defined points, and `p ≤ q` says that `dom p ⊆ dom q` and that `q` agrees with `p` on `dom p`.
* A nowhere constant function is one that is constant on no open interval (`IsNowhereConstant`).
* A Whitehead group (`IsWhiteheadGroup`) is an abelian group written additively (`AddCommGroup`); the
  extensions `H` it is tested against are abelian groups in the same universe, as in the standard
  notion. "Free" for such a group is `Module.Free ℤ G`.
* `cov(M)` (defined in Chapter 22, used in a Related Result here) is `covMeagre`: the least size of a
  family of meagre subsets (Mathlib's `IsMeagre`) of the Baire space `ℕ → ℕ` covering it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

-- Halbeisen 14.D.partial_ordering: mathlib. No declaration here; Mathlib's `Preorder P` is the notion,
-- with `p ≤ q` read as "q is stronger than p".

-- Halbeisen 14.D.compatible: new (defined in Chapter 6 for an arbitrary relation, reused). Use
-- `Halbeisen.Compatible (· ≤ ·) p₁ p₂` (some `q` with `p₁ ≤ q` and `p₂ ≤ q`) and
-- `Halbeisen.Incompatible (· ≤ ·) p₁ p₂`.

-- Halbeisen 14.D.antichain: new (defined in Chapter 6, reused). Use
-- `Halbeisen.IsForcingAntichain (· ≤ ·) A`. Mathlib's `IsAntichain` (pairwise incomparable) is a
-- different notion, so there is no bridge.

-- Halbeisen 14.D.directed: mathlib. Use `DirectedOn (· ≤ ·) C`.

-- Halbeisen 14.D.open: mathlib. Use `IsUpperSet C`.

-- Halbeisen 14.D.downwards_closed: mathlib. Use `IsLowerSet C`.

-- Halbeisen 14.D.dense: mathlib. Use `IsCofinal C`.

-- Halbeisen 14.D.countable_poset: mathlib. Use `Countable P`.

/-- Halbeisen 14.D.finite_partial_functions. Variant of Mathlib's partial functions: `FnPoset I J`
is the type of maps `p : I → Option J` whose set of defined points is finite, with the value `some j`
at the defined points and the values in `J`. This is the book's `Fn(I, J)` for arbitrary `I` and `J`. -/
def FnPoset (I : Type u) (J : Type v) : Type (max u v) :=
  {p : I → Option J // {i | (p i).isSome}.Finite}

/-- Halbeisen 14.D.finite_partial_functions. Variant: the domain `dom p` of a finite partial function,
namely the set of points at which `p` is defined. -/
def FnPoset.dom {I : Type u} {J : Type v} (p : FnPoset I J) : Set I :=
  {i | (p.1 i).isSome}

/-- Halbeisen 14.D.finite_partial_functions. Variant: the book's order on `Fn(I, J)`. The relation
`p ≤ q` says that every point where `p` is defined is also defined in `q`, with the same value. The
bridge `FnPoset.le_iff_dom_subset_and_restrict` states the book's two clauses. -/
instance FnPoset.instPreorder {I : Type u} {J : Type v} : Preorder (FnPoset I J) where
  le p q := ∀ i, p.1 i ≠ none → q.1 i = p.1 i
  le_refl _ _ _ := rfl
  le_trans p q r hpq hqr i hi :=
    (hqr i (by rw [hpq i hi]; exact hi)).trans (hpq i hi)

/-- Halbeisen 14.D.finite_partial_functions. Variant: the empty partial function is an element of
`Fn(I, J)`, so `Fn(I, J)` is never empty. -/
instance FnPoset.instInhabited {I : Type u} {J : Type v} : Inhabited (FnPoset I J) :=
  ⟨⟨fun _ => none, by simp⟩⟩

/-- Halbeisen 14.D.finite_partial_functions. Bridge: for finite partial functions `p, q`, the order
`p ≤ q` holds exactly when `dom p ⊆ dom q` and `q` takes the value `p i` at every `i ∈ dom p`. -/
theorem FnPoset.le_iff_dom_subset_and_restrict {I : Type u} {J : Type v} (p q : FnPoset I J) :
    p ≤ q ↔ p.dom ⊆ q.dom ∧ ∀ i ∈ p.dom, q.1 i = p.1 i := by
  constructor
  · intro h
    have hsub : ∀ i, i ∈ p.dom → i ∈ q.dom := fun i hi => by
      have h1 := h i (Option.isSome_iff_ne_none.mp hi)
      show (q.1 i).isSome = true
      rw [h1]
      exact hi
    exact ⟨hsub, fun i hi => h i (Option.isSome_iff_ne_none.mp hi)⟩
  · rintro ⟨_, hres⟩ i hi
    exact hres i (Option.isSome_iff_ne_none.mpr hi)

/-- Halbeisen 14.D.filter. Variant of Mathlib's `Order.IsIdeal`: a poset filter is a nonempty set
that is directed upwards and downwards closed, in the forcing order. The bridge is
`isPosetFilter_iff_isIdeal`. -/
def IsPosetFilter {P : Type u} [Preorder P] (F : Set P) : Prop :=
  F.Nonempty ∧ DirectedOn (· ≤ ·) F ∧ IsLowerSet F

/-- Halbeisen 14.D.filter. Bridge: a set is a poset filter exactly when Mathlib's `Order.IsIdeal`
holds of it. -/
theorem isPosetFilter_iff_isIdeal {P : Type u} [Preorder P] (F : Set P) :
    IsPosetFilter F ↔ Order.IsIdeal F := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h3, h1, h2⟩
  · intro h
    exact ⟨h.Nonempty, h.Directed, h.IsLowerSet⟩

/-- Halbeisen 14.D.generic_filter. New: `G` is `D`-generic when it is a poset filter that meets every
member of the family `D`. The book's standing hypothesis that the members of `D` are open and dense is
not part of this definition; the statements that use it add it. -/
def IsGenericFilter {P : Type u} [Preorder P] (D : Set (Set P)) (G : Set P) : Prop :=
  IsPosetFilter G ∧ ∀ d ∈ D, (G ∩ d).Nonempty

/-- Halbeisen 14.D.ccc. New: a poset satisfies the countable chain condition when every forcing
antichain in it is countable. -/
def CCC (P : Type u) [Preorder P] : Prop :=
  ∀ A : Set P, Halbeisen.IsForcingAntichain (· ≤ ·) A → A.Countable

/-- Halbeisen 14.D.centred. New: `Q` is centred when each finite subset of `Q` admits an element of
`P` lying above all its members; that element is allowed to lie outside `Q`. -/
def IsCentred {P : Type u} [Preorder P] (Q : Set P) : Prop :=
  ∀ F : Finset P, (F : Set P) ⊆ Q → ∃ p : P, ∀ q ∈ F, q ≤ p

/-- Halbeisen 14.D.sigma_centred. New: `P` is σ-centred when `P` is the union of countably many
centred subsets. -/
def IsSigmaCentred (P : Type u) [Preorder P] : Prop :=
  ∃ C : Set (Set P), C.Countable ∧ (∀ c ∈ C, IsCentred c) ∧ ⋃₀ C = Set.univ

/-- Halbeisen 14.D.sigma_linked. New: `P` is σ-linked when `P` is the union of countably many sets
indexed by `ω = ℕ`, each of whose members are pairwise compatible. -/
def IsSigmaLinked (P : Type u) [Preorder P] : Prop :=
  ∃ L : ℕ → Set P, (∀ n, ∀ p ∈ L n, ∀ q ∈ L n, Halbeisen.Compatible (· ≤ ·) p q) ∧
    ⋃ n, L n = Set.univ

/-- Halbeisen 14.D.ma_property. New: MA(PP) for a property `PP` of posets in `Type`. It says that for
every nonempty poset `P` with property `PP` and every family `D` of fewer than `𝔠` open dense subsets
of `P` there is a `D`-generic filter on `P`. The poset is required to be nonempty: a filter is
nonempty, so the empty poset with the empty family would otherwise refute the statement. -/
def MAProp (PP : (P : Type) → [Preorder P] → Prop) : Prop :=
  ∀ (P : Type) [Preorder P] [Nonempty P], PP P → ∀ D : Set (Set P),
    (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → Cardinal.mk D < Cardinal.continuum.{0} →
      ∃ G : Set P, IsGenericFilter D G

/-- Halbeisen 14.D.martins_axiom. New: Martin's Axiom, the statement MA(ccc). It says that for every
nonempty ccc poset `P` in `Type` and every family `D` of fewer than `𝔠` open dense subsets of `P`
there is a `D`-generic filter on `P`. Posets in `Type` suffice for the book: every poset it feeds to MA
is built from `ℕ`, the reals, finite sets and small ordinals. The poset is required to be nonempty, as
all of the book's posets are: a filter is nonempty, so the empty poset with the empty family would
otherwise refute the statement. -/
def MA : Prop :=
  ∀ (P : Type) [Preorder P] [Nonempty P], CCC P → ∀ D : Set (Set P),
    (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → Cardinal.mk D < Cardinal.continuum.{0} →
      ∃ G : Set P, IsGenericFilter D G

/-- Halbeisen 14.D.martins_axiom. Bridge: Martin's Axiom is MA(PP) for the property "ccc". -/
theorem ma_iff_maProp_ccc : MA ↔ MAProp (fun (P : Type) [Preorder P] => CCC P) := Iff.rfl

/-- Halbeisen 14.D.ma_kappa. New: MA(κ) for a cardinal κ. Whenever `P` is a nonempty ccc poset in
`Type` and `D` is a family with at most κ members, each open and dense in `P`, some `D`-generic filter
on `P` exists. The poset is required to be nonempty, as in `MA`. -/
def MAκ (κ : Cardinal.{0}) : Prop :=
  ∀ (P : Type) [Preorder P] [Nonempty P], CCC P → ∀ D : Set (Set P),
    (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → Cardinal.mk D ≤ κ →
      ∃ G : Set P, IsGenericFilter D G

/-- Halbeisen 14.D.martins_axiom. Bridge: Martin's Axiom holds exactly when MA(κ) holds for every
cardinal κ below `𝔠`. -/
theorem ma_iff_forall_maKappa :
    MA ↔ ∀ κ : Cardinal.{0}, κ < Cardinal.continuum.{0} → MAκ κ := by
  constructor
  · intro hMA κ hκ P _ _ hccc D hD hle
    exact hMA P hccc D hD (lt_of_le_of_lt hle hκ)
  · intro h P _ _ hccc D hD hlt
    exact h (Cardinal.mk D) hlt P hccc D hD le_rfl

/-- Halbeisen 14.D.ma_kappa. MA(κ) passes to smaller cardinals. -/
theorem MAκ.of_le {κ μ : Cardinal.{0}} (h : MAκ κ) (hμ : μ ≤ κ) : MAκ μ :=
  fun P _ _ hccc D hD hle => h P hccc D hD (hle.trans hμ)

/-- Halbeisen 14.D.ma_kappa. MA(ω) holds outright (the book notes that it is Proposition 14.0, the
Rasiowa–Sikorski lemma): this checks that the definition of MA(κ) is satisfiable. A countable family
of dense sets is met by Mathlib's ideal `Order.idealOfCofinals`, which is a filter in the book's
order; neither ccc nor openness is needed. -/
theorem maκ_aleph0 : MAκ Cardinal.aleph0 := by
  intro P _ _ _ D hD hle
  have hc : D.Countable := Set.countable_coe_iff.mp (Cardinal.mk_le_aleph0_iff.mp hle)
  have : Encodable D := hc.toEncodable
  let 𝒟 : D → Order.Cofinal P := fun d => ⟨d.1, (hD d.1 d.2).2⟩
  let p : P := Classical.arbitrary P
  refine ⟨(Order.idealOfCofinals p 𝒟 : Set P),
    (isPosetFilter_iff_isIdeal _).mpr (Order.idealOfCofinals p 𝒟).isIdeal, fun d hd => ?_⟩
  obtain ⟨x, hxd, hxG⟩ := Order.cofinal_meets_idealOfCofinals p 𝒟 ⟨d, hd⟩
  exact ⟨x, hxG, hxd⟩

/-- Halbeisen 14.D.ma_property. MA(PP) passes to stronger properties: if every poset with property
`PP` has property `QQ`, then MA(QQ) implies MA(PP). This gives the book's chain of implications from
MA through MA(σ-centred) to MA(countable) once the inclusions of the properties are proved. -/
theorem MAProp.mono {PP QQ : (P : Type) → [Preorder P] → Prop}
    (hPQ : ∀ (P : Type) [Preorder P], PP P → QQ P) (h : MAProp QQ) : MAProp PP :=
  fun P _ _ hP D hD hlt => h P (hPQ P hP) D hD hlt

/-- Halbeisen 14.D.magic_set. New: a function `f : ℝ → ℝ` is nowhere constant when it is constant on
no open interval `(a, b)` with `a < b`. -/
def IsNowhereConstant (f : ℝ → ℝ) : Prop :=
  ∀ a b : ℝ, a < b → ¬ ∃ c : ℝ, ∀ x ∈ Set.Ioo a b, f x = c

/-- Halbeisen 14.D.magic_set. New: a set of reals `M` is magic when for any two continuous nowhere
constant functions `f, g : ℝ → ℝ` we have `f ≠ g` exactly when neither of the images `f[M]`, `g[M]`
is contained in the other. -/
def IsMagicSet (M : Set ℝ) : Prop :=
  ∀ f g : ℝ → ℝ, Continuous f → Continuous g → IsNowhereConstant f → IsNowhereConstant g →
    (f ≠ g ↔ (¬ (f '' M ⊆ g '' M) ∧ ¬ (g '' M ⊆ f '' M)))

/-- Halbeisen 14.D.whitehead_group. New: an abelian group `G` (written additively) is a Whitehead
group when every surjective homomorphism `h : H → G` from an abelian group `H` whose kernel is
isomorphic to `ℤ` has a right inverse homomorphism `g : G → H`, that is `h ∘ g` is the identity of
`G`. The groups `H` are abelian, as in the standard notion (vanishing of `Ext(G, ℤ)`), and they range
over the universe of `G`, which loses nothing because such an `H` has the cardinality of `G × ℤ`. -/
def IsWhiteheadGroup (G : Type u) [AddCommGroup G] : Prop :=
  ∀ (H : Type u) [AddCommGroup H] (h : H →+ G), Function.Surjective h →
    Nonempty (h.ker ≃+ ℤ) → ∃ g : G →+ H, h.comp g = AddMonoidHom.id G

/-- Halbeisen 22.D.covering_number_meagre (used by Related Result 108 of Chapter 14). New: `cov(M)`,
the least cardinality of a family of meagre subsets of the Baire space `ℕ → ℕ` (product topology,
Mathlib's instance) whose union is the whole space. Meagre is Mathlib's `IsMeagre`, which is the
book's notion (see `isMeagreSet_iff`). The family of singletons is a witness
(`covMeagre_exists_witness`), so the infimum is attained and is no junk value. -/
noncomputable def covMeagre : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set (ℕ → ℕ)), (∀ c ∈ C, IsMeagre c) ∧ ⋃₀ C = Set.univ ∧ Cardinal.mk C = κ}

/-- Halbeisen 22.D.covering_number_meagre. Any covering family of meagre sets bounds `cov(M)`. -/
theorem covMeagre_le_of_witness {C : Set (Set (ℕ → ℕ))} (hC : ∀ c ∈ C, IsMeagre c)
    (hU : ⋃₀ C = Set.univ) : covMeagre ≤ Cardinal.mk C :=
  csInf_le' ⟨C, hC, hU, rfl⟩

/-- Halbeisen 22.D.covering_number_meagre. A singleton is meagre in the Baire space, since the
space has no isolated points. -/
theorem isMeagre_singleton_baire (f : ℕ → ℕ) : IsMeagre ({f} : Set (ℕ → ℕ)) := by
  apply IsNowhereDense.isMeagre
  rw [isClosed_singleton.isNowhereDense_iff]
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hxf : x = f := interior_subset hx
  subst hxf
  have hnhds : ({x} : Set (ℕ → ℕ)) ∈ nhds x := mem_interior_iff_mem_nhds.1 hx
  let g : ℕ → ℕ → ℕ := fun n => Function.update x n (x n + 1)
  have hg : Filter.Tendsto g Filter.atTop (nhds x) := by
    refine tendsto_pi_nhds.2 fun k => ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop k] with n hn
    simp [g, Function.update_of_ne (ne_of_gt hn).symm]
  obtain ⟨n, hn⟩ := (hg.eventually hnhds).exists
  have := congrFun (Set.mem_singleton_iff.1 hn) n
  simp [g] at this

/-- Halbeisen 22.D.covering_number_meagre. The set whose infimum defines `cov(M)` is nonempty: the
singletons form a covering family of meagre sets. -/
theorem covMeagre_exists_witness :
    ∃ C : Set (Set (ℕ → ℕ)), (∀ c ∈ C, IsMeagre c) ∧ ⋃₀ C = Set.univ := by
  refine ⟨Set.range fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)), ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact isMeagre_singleton_baire f
  · exact Set.eq_univ_of_forall fun f => ⟨{f}, ⟨f, rfl⟩, rfl⟩

end Halbeisen
