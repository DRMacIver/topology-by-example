/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SparseTwin036

/-!
# A sequential, sequentially compact Hausdorff space that is not Baire

Let `T` be the set of finite sequences of natural numbers, and let `g α`, for `α < ω₁`, be functions
from `T` to the natural numbers that increase and dominate modulo finite sets. Such a scale exists
if the dominating number is `ℵ₁`, in particular under the continuum hypothesis.

Call a sequence `t⌢n` a root for `g α` if `n < g α t`, and call the empty sequence a root. Let `R α`
be the set of roots for `g α`. A subset `U` of the disjoint union of `T` and `ω₁` is open if

* with `s ∈ T` it contains `s⌢n` for almost all `n`;
* its trace on `ω₁` is open;
* with `α < ω₁` it contains almost all points of `R α` outside finitely many sets `R β`, `β < α`.

The space has the following properties.

* It is Hausdorff. Every sequence has a longest initial segment that is a root for `g α`, and a
  union of fibres of this map from `T` to `R α` is open in `T`. Such unions separate the points,
  because `R β \ R α` is finite for `β < α`.
* It is sequentially compact. Consider a sequence of distinct points of `T`. If it has infinitely
  many terms `t⌢n` for some `t`, a subsequence converges to `t`. Otherwise it has infinitely many
  terms in some `R α`, and for the least such `α` these terms converge to `α`.
* It is sequential, and hence has countable tightness.
* It is not a Baire space, since `T` is a countable open set without isolated points.

Thus the statement that every sequentially compact Hausdorff space with countable tightness is a
Baire space fails under the continuum hypothesis, and it is not a theorem of ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ScaleTree

/-! ### Roots -/

/-- The empty sequence is a root, and an extension is a root if its new term is small. Sequences
grow at their head. -/
def IsRoot (f : List ℕ → ℕ) : List ℕ → Prop
  | [] => True
  | n :: t => n < f t

/-- The longest initial segment that is a root. -/
def rootOf (f : List ℕ → ℕ) : List ℕ → List ℕ
  | [] => []
  | n :: t => if n < f t then n :: t else rootOf f t

theorem isRoot_rootOf (f : List ℕ → ℕ) (s : List ℕ) : IsRoot f (rootOf f s) := by
  induction s with
  | nil => trivial
  | cons n t ih =>
    by_cases h : n < f t
    · simp only [rootOf, h, ↓reduceIte]
      exact h
    · simpa only [rootOf, h, ↓reduceIte] using ih

theorem rootOf_eq {f : List ℕ → ℕ} {s : List ℕ} (h : IsRoot f s) : rootOf f s = s := by
  cases s with
  | nil => rfl
  | cons n t => exact ite_eq_left h

theorem rootOf_cons {f : List ℕ → ℕ} {t : List ℕ} {n : ℕ} (h : f t ≤ n) :
    rootOf f (n :: t) = rootOf f t := ite_eq_right (not_lt.mpr h)

/-! ### Scales -/

/-- A family of functions increasing and dominating modulo finite sets. -/
structure IsScale (g : OmegaOne → List ℕ → ℕ) : Prop where
  /-- Later functions are larger almost everywhere. -/
  mono : ∀ γ α, γ < α → {t | g α t < g γ t}.Finite
  /-- Every function is almost everywhere at most a member. -/
  dominating : ∀ h : List ℕ → ℕ, ∃ α, {t | g α t < h t}.Finite

/-- Countably many functions have a common bound modulo finite sets. -/
theorem exists_bound {ι : Type*} [Countable ι] (f : ι → List ℕ → ℕ) :
    ∃ h : List ℕ → ℕ, ∀ i, {t | h t < f i t}.Finite := by
  obtain ⟨c, hc⟩ := exists_injective_nat ι
  let F (k : ℕ) (t : List ℕ) : ℕ := sSup {m | ∃ i, c i = k ∧ m = f i t}
  have hF (i : ι) (t : List ℕ) : F (c i) t = f i t := by
    have : {m | ∃ j, c j = c i ∧ m = f j t} = {f i t} := by
      ext m
      constructor
      · rintro ⟨j, hj, rfl⟩
        rw [hc hj]
        rfl
      · rintro rfl
        exact ⟨i, rfl, rfl⟩
    simp only [F, this, csSup_singleton]
  refine ⟨fun t ↦ (Finset.range (Encodable.encode t + 1)).sup fun k ↦ F k t, fun i ↦ ?_⟩
  refine ((finite_Iio (c i)).preimage (f := (Encodable.encode : List ℕ → ℕ))
    Encodable.encode_injective.injOn).subset fun t ht ↦ ?_
  by_contra h
  refine (not_le.mpr (mem_ofPred_eq ▸ ht)) ?_
  rw [← hF]
  exact Finset.le_sup (f := fun k ↦ F k t)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le (not_lt.mp h)))

/-- A dominating family indexed by the countable ordinals gives a scale. -/
theorem exists_isScale_of_family (d : OmegaOne → List ℕ → ℕ)
    (hd : ∀ h : List ℕ → ℕ, ∃ α, {t | d α t < h t}.Finite) : ∃ g, IsScale g := by
  have step (α : OmegaOne) (old : ∀ γ, γ < α → List ℕ → ℕ) : ∃ h : List ℕ → ℕ,
      (∀ γ hγ, {t | h t < old γ hγ t}.Finite) ∧ {t | h t < d α t}.Finite := by
    have := (OmegaOne.countable_Iio α).to_subtype
    obtain ⟨h, hh⟩ := exists_bound fun i : Option (Iio α) ↦
      i.elim (d α) fun γ ↦ old γ.val γ.property
    exact ⟨h, fun γ hγ ↦ hh (some ⟨γ, hγ⟩), hh none⟩
  choose next h₁ h₂ using step
  let g : OmegaOne → List ℕ → ℕ := wellFounded_lt.fix next
  have hg (α : OmegaOne) : g α = next α fun γ _ ↦ g γ := wellFounded_lt.fix_eq _ _
  refine ⟨g, fun γ α hγ ↦ ?_, fun h ↦ ?_⟩
  · rw [hg α]
    exact h₁ α _ γ hγ
  · obtain ⟨α, hα⟩ := hd h
    refine ⟨α, ((h₂ α fun γ _ ↦ g γ).union hα).subset fun t ht ↦ ?_⟩
    rw [hg α] at ht
    exact (lt_or_ge (next α (fun γ _ ↦ g γ) t) (d α t)).imp id fun h' ↦
      lt_of_le_of_lt h' ht

/-- There is a scale if the dominating number is `ℵ₁`. -/
theorem exists_isScale (h : CardinalCharacteristics.dominatingNumber = ℵ₁) : ∃ g, IsScale g := by
  obtain ⟨d, hd⟩ := CardinalCharacteristics.exists_indexed_dominating
  have hc : #OmegaOne = #CardinalCharacteristics.DominatingIndex := by
    rw [CardinalCharacteristics.cardinal_dominatingIndex, h, OmegaOne,
      Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  obtain ⟨c⟩ : Nonempty (List ℕ ≃ ℕ) := ⟨Denumerable.eqv _⟩
  refine exists_isScale_of_family (fun α t ↦ d (e α) (c t)) fun k ↦ ?_
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hd fun n ↦ k (c.symm n)
  refine ⟨e.symm i, ?_⟩
  rw [← Nat.cofinite_eq_atTop] at hi
  refine ((eventually_cofinite.mp hi).preimage (f := c) c.injective.injOn).subset fun t ht ↦ ?_
  simpa using ht

/-! ### The space -/

/-- The finite sequences and the countable ordinals. -/
def Space (_g : OmegaOne → List ℕ → ℕ) : Type := List ℕ ⊕ OmegaOne

variable {g : OmegaOne → List ℕ → ℕ}

/-- The point given by a finite sequence. -/
def seq (s : List ℕ) : Space g := Sum.inl s

/-- The point given by a countable ordinal. -/
def lim (α : OmegaOne) : Space g := Sum.inr α

theorem seq_injective : Function.Injective (seq : List ℕ → Space g) := Sum.inl_injective

theorem seq_ne_lim (s : List ℕ) (α : OmegaOne) : (seq s : Space g) ≠ lim α := Sum.inl_ne_inr

/-- The points of a set of roots for `g α` outside some earlier ones and outside a set `U`. -/
def Missing (α : OmegaOne) (F : Finset OmegaOne) (U : Set (Space g)) : Set (List ℕ) :=
  {s | IsRoot (g α) s ∧ (∀ β ∈ F, ¬ IsRoot (g β) s) ∧ seq s ∉ U}

theorem Missing.mono {α : OmegaOne} {F F' : Finset OmegaOne} {U U' : Set (Space g)} (hF : F ⊆ F')
    (hU : U ⊆ U') : Missing α F' U' ⊆ Missing α F U :=
  fun _ hs ↦ ⟨hs.1, fun β hβ ↦ hs.2.1 β (hF hβ), fun h ↦ hs.2.2 (hU h)⟩

instance : TopologicalSpace (Space g) where
  IsOpen U := (∀ s, seq s ∈ U → ∀ᶠ n in atTop, seq (n :: s) ∈ U) ∧ IsOpen (lim ⁻¹' U) ∧
    ∀ α, lim α ∈ U → ∃ F : Finset OmegaOne, (∀ β ∈ F, β < α) ∧ (Missing α F U).Finite
  isOpen_univ := ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _, isOpen_univ,
    fun α _ ↦ ⟨∅, by simp, by simp [Missing]⟩⟩
  isOpen_inter := by
    classical
    rintro U V ⟨h₁, h₂, h₃⟩ ⟨k₁, k₂, k₃⟩
    refine ⟨fun s hs ↦ (h₁ s hs.1).and (k₁ s hs.2), h₂.inter k₂, fun α hα ↦ ?_⟩
    obtain ⟨F, hF, hU⟩ := h₃ α hα.1
    obtain ⟨F', hF', hV⟩ := k₃ α hα.2
    refine ⟨F ∪ F', fun β hβ ↦ (Finset.mem_union.mp hβ).elim (hF β) (hF' β),
      (hU.union hV).subset ?_⟩
    rintro s ⟨hs, hsF, hsU⟩
    by_cases h : seq s ∈ U
    · exact Or.inr ⟨hs, fun β hβ ↦ hsF β (Finset.mem_union_right _ hβ), fun h' ↦ hsU ⟨h, h'⟩⟩
    · exact Or.inl ⟨hs, fun β hβ ↦ hsF β (Finset.mem_union_left _ hβ), h⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨?_, ?_, ?_⟩
    · rintro s ⟨U, hU, hs⟩
      filter_upwards [(hS U hU).1 s hs] with n hn using ⟨U, hU, hn⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    · rintro α ⟨U, hU, hα⟩
      obtain ⟨F, hF, h⟩ := (hS U hU).2.2 α hα
      exact ⟨F, hF, h.subset (Missing.mono Finset.Subset.rfl (subset_sUnion_of_mem hU))⟩

theorem isOpen_iff {U : Set (Space g)} : IsOpen U ↔
    (∀ s, seq s ∈ U → ∀ᶠ n in atTop, seq (n :: s) ∈ U) ∧ IsOpen (lim ⁻¹' U) ∧
      ∀ α, lim α ∈ U → ∃ F : Finset OmegaOne, (∀ β ∈ F, β < α) ∧ (Missing α F U).Finite := Iff.rfl

theorem continuous_lim : Continuous (lim : OmegaOne → Space g) :=
  continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).2.1

theorem tendsto_cons (s : List ℕ) :
    Tendsto (fun n ↦ (seq (n :: s) : Space g)) atTop (𝓝 (seq s)) :=
  tendsto_nhds.mpr fun _ hU hs ↦ (isOpen_iff.mp hU).1 s hs

/-- Roots for `g α` that leave every finite set and every earlier set of roots converge to `α`. -/
theorem tendsto_lim {r : ℕ → List ℕ} {α : OmegaOne} (hr : Tendsto r atTop cofinite)
    (hα : ∀ n, IsRoot (g α) (r n)) (hβ : ∀ β < α, ∀ᶠ n in atTop, ¬ IsRoot (g β) (r n)) :
    Tendsto (fun n ↦ (seq (r n) : Space g)) atTop (𝓝 (lim α)) := by
  refine tendsto_nhds.mpr fun U hU hαU ↦ ?_
  obtain ⟨F, hF, hfin⟩ := (isOpen_iff.mp hU).2.2 α hαU
  have hF' : ∀ᶠ n in atTop, ∀ β ∈ F, ¬ IsRoot (g β) (r n) :=
    (Finset.eventually_all F).mpr fun β hβF ↦ hβ β (hF β hβF)
  filter_upwards [hF', hr.eventually hfin.compl_mem_cofinite] with n h₁ h₂
  by_contra h
  exact h₂ ⟨hα n, h₁, h⟩

/-! ### Separation -/

/-- The points of `T` with root in `S` and the points of `ω₁` in `I`. -/
def piece (f : List ℕ → ℕ) (S : Set (List ℕ)) (I : Set OmegaOne) : Set (Space g) :=
  seq '' (rootOf f ⁻¹' S) ∪ lim '' I

theorem seq_mem_piece {f : List ℕ → ℕ} {S : Set (List ℕ)} {I : Set OmegaOne} {s : List ℕ} :
    (seq s : Space g) ∈ piece f S I ↔ rootOf f s ∈ S := by
  constructor
  · rintro (⟨t, ht, h⟩ | ⟨α, _, h⟩)
    · exact seq_injective h ▸ ht
    · exact (seq_ne_lim s α h.symm).elim
  · exact fun h ↦ Or.inl ⟨s, h, rfl⟩

theorem lim_mem_piece {f : List ℕ → ℕ} {S : Set (List ℕ)} {I : Set OmegaOne} {α : OmegaOne} :
    (lim α : Space g) ∈ piece f S I ↔ α ∈ I := by
  constructor
  · rintro (⟨t, _, h⟩ | ⟨β, hβ, h⟩)
    · exact (seq_ne_lim t α h).elim
    · exact Sum.inr_injective h ▸ hβ
  · exact fun h ↦ Or.inr ⟨α, h, rfl⟩

theorem isOpen_piece {f : List ℕ → ℕ} {S : Set (List ℕ)} {I : Set OmegaOne} (hI : IsOpen I)
    (h : ∀ α ∈ I, ∃ F : Finset OmegaOne, (∀ β ∈ F, β < α) ∧
      {s | IsRoot (g α) s ∧ (∀ β ∈ F, ¬ IsRoot (g β) s) ∧ rootOf f s ∉ S}.Finite) :
    IsOpen (piece f S I : Set (Space g)) := by
  refine isOpen_iff.mpr ⟨fun s hs ↦ ?_, ?_, fun α hα ↦ ?_⟩
  · filter_upwards [eventually_ge_atTop (f s)] with n hn
    rw [seq_mem_piece] at hs ⊢
    rwa [rootOf_cons hn]
  · convert hI
    ext α
    exact lim_mem_piece
  · obtain ⟨F, hF, hfin⟩ := h α (lim_mem_piece.mp hα)
    exact ⟨F, hF, hfin.subset fun s hs ↦ ⟨hs.1, hs.2.1, fun h ↦ hs.2.2 (seq_mem_piece.mpr h)⟩⟩

theorem disjoint_piece {f : List ℕ → ℕ} {S S' : Set (List ℕ)} {I I' : Set OmegaOne}
    (hS : Disjoint S S') (hI : Disjoint I I') :
    Disjoint (piece f S I : Set (Space g)) (piece f S' I') := by
  refine disjoint_left.mpr ?_
  rintro (s | α) h h'
  · exact disjoint_left.mp hS (seq_mem_piece.mp h) (seq_mem_piece.mp h')
  · exact disjoint_left.mp hI (lim_mem_piece.mp h) (lim_mem_piece.mp h')

/-- Roots for an earlier function are almost all roots for a later one. -/
theorem IsScale.finite_sdiff (hg : IsScale g) {γ α : OmegaOne} (h : γ ≤ α) :
    {s | IsRoot (g γ) s ∧ ¬ IsRoot (g α) s}.Finite := by
  rcases h.eq_or_lt with rfl | h
  · simp
  · refine ((hg.mono γ α h).biUnion fun t _ ↦
      (finite_Iio (g γ t)).image fun n ↦ n :: t).subset ?_
    rintro (_ | ⟨n, t⟩) ⟨h₁, h₂⟩
    · exact (h₂ trivial).elim
    · exact mem_iUnion₂.mpr ⟨t, lt_of_le_of_lt (not_lt.mp h₂) h₁, n, h₁, rfl⟩

theorem t2Space (hg : IsScale g) : T2Space (Space g) := by
  have key₀ (s : List ℕ) (α : OmegaOne) : ∃ U V : Set (Space g), IsOpen U ∧ IsOpen V ∧
      seq s ∈ U ∧ lim α ∈ V ∧ Disjoint U V := by
    refine ⟨piece (g α) {rootOf (g α) s} ∅, piece (g α) {rootOf (g α) s}ᶜ (Iic α),
      isOpen_piece isOpen_empty (by simp), isOpen_piece (OmegaOne.isOpen_Iic α) fun γ hγ ↦
        ⟨∅, by simp, ?_⟩, seq_mem_piece.mpr rfl, lim_mem_piece.mpr self_mem_Iic,
      disjoint_piece disjoint_compl_right (empty_disjoint _)⟩
    refine ((hg.finite_sdiff hγ).insert (rootOf (g α) s)).subset fun r hr ↦ ?_
    by_cases h : IsRoot (g α) r
    · have h' := not_not.mp hr.2.2
      rw [rootOf_eq h] at h'
      exact Or.inl h'
    · exact Or.inr ⟨hr.1, h⟩
  have key₁ (α α' : OmegaOne) (hα : α < α') : ∃ U V : Set (Space g), IsOpen U ∧ IsOpen V ∧
      lim α ∈ U ∧ lim α' ∈ V ∧ Disjoint U V := by
    refine ⟨piece (g α') {r | IsRoot (g α) r} (Iic α),
      piece (g α') {r | IsRoot (g α) r}ᶜ (Ioi α ∩ Iic α'),
      isOpen_piece (OmegaOne.isOpen_Iic α) fun γ hγ ↦ ⟨∅, by simp, ?_⟩,
      isOpen_piece (isOpen_Ioi.inter (OmegaOne.isOpen_Iic α')) fun γ hγ ↦
        ⟨{α}, by simpa using hγ.1, ?_⟩, lim_mem_piece.mpr self_mem_Iic,
      lim_mem_piece.mpr ⟨hα, self_mem_Iic⟩, disjoint_piece disjoint_compl_right
        (disjoint_left.mpr fun γ hγ hγ' ↦ (mem_Iic.mp hγ).not_gt hγ'.1)⟩
    · refine ((hg.finite_sdiff hγ).union (hg.finite_sdiff (le_trans hγ hα.le))).subset
        fun r hr ↦ ?_
      by_cases h : IsRoot (g α') r
      · have h' := hr.2.2
        rw [rootOf_eq h] at h'
        exact Or.inl ⟨hr.1, h'⟩
      · exact Or.inr ⟨hr.1, h⟩
    · refine (hg.finite_sdiff hγ.2).subset fun r hr ↦ ⟨hr.1, fun h ↦ hr.2.2 ?_⟩
      rw [rootOf_eq h]
      exact hr.2.1 α (Finset.mem_singleton_self α)
  refine ⟨?_⟩
  rintro (s | α) (t | β) hne
  · let N := fun _ : List ℕ ↦ s.sum + t.sum + 1
    have hN (u : List ℕ) (hu : u.sum ≤ s.sum + t.sum) : IsRoot N u := by
      cases u with
      | nil => trivial
      | cons n u =>
        rw [List.sum_cons] at hu
        change n < s.sum + t.sum + 1
        omega
    have hs := rootOf_eq (hN s (by omega))
    have ht := rootOf_eq (hN t (by omega))
    refine ⟨piece N {s} ∅, piece N {t} ∅, isOpen_piece isOpen_empty (by simp),
      isOpen_piece isOpen_empty (by simp), seq_mem_piece.mpr hs, seq_mem_piece.mpr ht,
      disjoint_piece (disjoint_singleton.mpr fun h ↦ hne (congrArg Sum.inl h))
        (empty_disjoint _)⟩
  · exact key₀ s β
  · obtain ⟨U, V, hU, hV, h₁, h₂, h⟩ := key₀ t α
    exact ⟨V, U, hV, hU, h₂, h₁, h.symm⟩
  · rcases lt_trichotomy α β with h | h | h
    · exact key₁ α β h
    · exact (hne (congrArg Sum.inr h)).elim
    · obtain ⟨U, V, hU, hV, h₁, h₂, h⟩ := key₁ β α h
      exact ⟨V, U, hV, hU, h₂, h₁, h.symm⟩

/-! ### Sequences -/

/-- A sequence that takes each value finitely often leaves every finite set. -/
theorem tendsto_cofinite_of_ne {r : ℕ → List ℕ} (h : ∀ t, ∀ᶠ n in atTop, r n ≠ t) :
    Tendsto r atTop cofinite := by
  intro S hS
  have h' := (eventually_all_finite (mem_cofinite.mp hS)).mpr fun t _ ↦ h t
  exact h'.mono fun n hn ↦ by_contra fun hnS ↦ hn _ hnS rfl

/-- A sequence of finite sequences has a subsequence converging in the space. -/
theorem exists_subseq (hg : IsScale g) (r : ℕ → List ℕ) : ∃ x : Space g, ∃ φ : ℕ → ℕ,
    StrictMono φ ∧ Tendsto (fun n ↦ (seq (r (φ n)) : Space g)) atTop (𝓝 x) := by
  by_cases h₀ : ∃ t, ∃ᶠ n in atTop, r n = t
  · obtain ⟨t, ht⟩ := h₀
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop ht
    refine ⟨seq t, φ, hφ, tendsto_const_nhds.congr fun n ↦ ?_⟩
    rw [h n]
  · push Not at h₀
    have hr : Tendsto r atTop cofinite := tendsto_cofinite_of_ne h₀
    by_cases h₁ : ∃ t, ∃ᶠ n in atTop, ∃ m, r n = m :: t
    · obtain ⟨t, ht⟩ := h₁
      obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop ht
      refine ⟨seq t, φ, hφ, tendsto_nhds.mpr fun U hU htU ↦ ?_⟩
      have hfin : {m | seq (m :: t) ∉ U}.Finite := by
        have := (isOpen_iff.mp hU).1 t htU
        rwa [← Nat.cofinite_eq_atTop, eventually_cofinite] at this
      filter_upwards [(hr.comp hφ.tendsto_atTop).eventually
        (hfin.image fun m ↦ m :: t).compl_mem_cofinite] with n hn
      obtain ⟨m, hm⟩ := h n
      by_contra hnU
      refine hn ⟨m, fun hmU ↦ hnU ?_, hm.symm⟩
      change seq (r (φ n)) ∈ U
      rwa [hm]
    · push Not at h₁
      have hex : ∃ α, ∃ᶠ n in atTop, IsRoot (g α) (r n) := by
        have hb (t : List ℕ) : ∃ k, ∀ n m, r n = m :: t → m < k := by
          obtain ⟨N, hN⟩ := eventually_atTop.mp (h₁ t)
          obtain ⟨k, hk⟩ := ((finite_Iio N).image fun n ↦ (r n).head?.getD 0).bddAbove
          refine ⟨k + 1, fun n m hm ↦ Nat.lt_succ_of_le (hk ⟨n, ?_, by simp [hm]⟩)⟩
          exact not_le.mp fun h ↦ hN n h m hm
        choose k hk using hb
        obtain ⟨α, hα⟩ := hg.dominating k
        refine ⟨α, Eventually.frequently ?_⟩
        have h' := (eventually_all_finite hα).mpr fun t _ ↦ h₁ t
        filter_upwards [h'] with n hn
        cases hrn : r n with
        | nil => trivial
        | cons m t =>
          change m < g α t
          by_contra hm
          exact hn t (lt_of_le_of_lt (not_lt.mp hm) (hk t n m hrn)) m hrn
      obtain ⟨α, hα, hmin⟩ := wellFounded_lt.has_min {α | ∃ᶠ n in atTop, IsRoot (g α) (r n)} hex
      obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hα
      refine ⟨lim α, φ, hφ, tendsto_lim (hr.comp hφ.tendsto_atTop) h fun β hβ ↦ ?_⟩
      exact hφ.tendsto_atTop.eventually (not_frequently.mp fun h' ↦ hmin β h' hβ)

theorem seqCompactSpace (hg : IsScale g) : SeqCompactSpace (Space g) := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, ∃ α, x n = lim α
  · obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop h
    choose a ha using h
    obtain ⟨α, ψ, hψ, hα⟩ := SeqCompactSpace.tendsto_subseq a
    refine ⟨lim α, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    refine ((continuous_lim.tendsto α).comp hα).congr fun n ↦ (ha (ψ n)).symm
  · have h' : ∃ᶠ n in atTop, ∃ s, x n = seq s := by
      refine ((not_frequently.mp h).mono fun n hn ↦ ?_).frequently
      cases hx : x n with
      | inl s => exact ⟨s, rfl⟩
      | inr α => exact (hn ⟨α, hx⟩).elim
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop h'
    choose r hr using h
    obtain ⟨y, ψ, hψ, hy⟩ := exists_subseq hg r
    exact ⟨y, mem_univ _, φ ∘ ψ, hφ.comp hψ, hy.congr fun n ↦ (hr (ψ n)).symm⟩

instance sequentialSpace : SequentialSpace (Space g) := by
  classical
  refine ⟨fun C hC ↦ isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun s hs ↦ ?_, ?_, fun α hα ↦ ?_⟩)⟩
  · by_contra h
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
    exact hs (hC (fun n ↦ not_not.mp (h n)) ((tendsto_cons s).comp hφ.tendsto_atTop))
  · have h : IsSeqClosed (lim ⁻¹' C) := fun a α ha hα ↦
      hC ha ((continuous_lim.tendsto α).comp hα)
    exact h.isClosed.isOpen_compl
  · by_contra! h
    have hne : (insert α (Iio α)).Nonempty := ⟨α, mem_insert _ _⟩
    obtain ⟨b, hb⟩ := ((OmegaOne.countable_Iio α).insert α).exists_eq_range hne
    let F (n : ℕ) : Finset OmegaOne := ((Finset.range n).image b).filter (· < α)
    have hF (n : ℕ) : ∀ β ∈ F n, β < α := fun β hβ ↦ (Finset.mem_filter.mp hβ).2
    have hex (n : ℕ) : ∃ s ∈ Missing α (F n) Cᶜ, n ≤ Encodable.encode s := by
      by_contra! h'
      refine h (F n) (hF n) (((finite_Iio n).preimage
        (f := (Encodable.encode : List ℕ → ℕ)) Encodable.encode_injective.injOn).subset h')
    choose r hr hrn using hex
    refine hα (hC (fun n ↦ not_not.mp (hr n).2.2) (tendsto_lim (tendsto_cofinite_of_ne fun t ↦ ?_)
      (fun n ↦ (hr n).1) fun β hβ ↦ ?_))
    · filter_upwards [eventually_gt_atTop (Encodable.encode t)] with n hn he
      exact hn.not_ge (he ▸ hrn n)
    · obtain ⟨k, hk⟩ := hb.le (mem_insert_of_mem α hβ)
      filter_upwards [eventually_gt_atTop k] with n hn
      exact (hr n).2.1 β (Finset.mem_filter.mpr
        ⟨Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr hn, hk⟩, hβ⟩)

theorem not_baireSpace (hg : IsScale g) : ¬ BaireSpace (Space g) := by
  intro _
  have := t2Space hg
  have hd := dense_iInter_of_isOpen (f := fun s : List ℕ ↦ ({seq s}ᶜ : Set (Space g)))
    (fun s ↦ isOpen_compl_singleton) fun s ↦ ?_
  · have ho : IsOpen (range (seq : List ℕ → Space g)) := by
      refine isOpen_iff.mpr ⟨fun s _ ↦ Eventually.of_forall fun n ↦ mem_range_self _, ?_, ?_⟩
      · convert isOpen_empty
        refine eq_empty_iff_forall_notMem.mpr ?_
        rintro α ⟨s, hs⟩
        exact seq_ne_lim s α hs
      · rintro α ⟨s, hs⟩
        exact (seq_ne_lim s α hs).elim
    obtain ⟨_, ⟨s, rfl⟩, hs⟩ := hd.inter_open_nonempty _ ho ⟨seq [], mem_range_self _⟩
    exact mem_iInter.mp hs s rfl
  · refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    by_cases h : x = seq s
    · obtain ⟨n, hn⟩ := ((isOpen_iff.mp hU).1 s (h ▸ hx)).exists
      exact ⟨_, hn, fun h ↦ List.cons_ne_self n s (seq_injective h)⟩
    · exact ⟨x, hx, h⟩

/-! ### The statement -/

/-- If the dominating number is `ℵ₁`, a sequential, sequentially compact Hausdorff space need not
be a Baire space. -/
theorem exists_sequential_seqCompact_t2_not_baire
    (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ KCSquare X ∧ SeqCompactSpace X ∧
      CountablyCompactSpace X ∧ SequentialSpace X ∧ CountablyTightSpace X ∧ ¬ BaireSpace X := by
  obtain ⟨g, hg⟩ := exists_isScale h
  have := t2Space hg
  have := seqCompactSpace hg
  exact ⟨Space g, inferInstance, inferInstance, kcSquare_of_t2Space, inferInstance, inferInstance,
    inferInstance, CompactHausdorff.sequential_countablyTight, not_baireSpace hg⟩

/-- Every sequentially compact Hausdorff space with countable tightness is a Baire space. -/
def Statement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → SeqCompactSpace X → CountablyTightSpace X →
    BaireSpace X

/-- The statement fails under the continuum hypothesis. -/
theorem not_statement (h : continuum.{0} = ℵ₁) : ¬ Statement := by
  obtain ⟨X, _, h₁, -, h₂, -, -, h₃, hX⟩ := exists_sequential_seqCompact_t2_not_baire
    ((CardinalCharacteristics.bounding_dominating_eq_of_ch h).2.trans h)
  exact fun hs ↦ hX (hs X h₁ h₂ h₃)

/-- It is consistent with ZFC that the continuum hypothesis holds and the statement fails. -/
def failureConsistentWithZFC : Forcing.ConsistentWithZFC (¬ Statement ∧ continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC.congr
    ⟨fun h ↦ ⟨not_statement h, h⟩, fun h ↦ h.2⟩

end TopologyByExample.OpenProblems.Solutions.ScaleTree
