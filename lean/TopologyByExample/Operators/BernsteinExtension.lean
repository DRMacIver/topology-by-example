/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderTree
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RetractGames
public import Mathlib.Topology.Compactness.SigmaCompact
import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.MetricSpace.Polish

/-!
# Extensions by copies of a space with Bernstein exceptional sets

Embed the countable ordinals in the Cantor space, and choose pairwise disjoint Bernstein sets
outside the image. Assign one of these sets to each point of a space `X`, different points having
different sets if there are at most continuum many of them. The Bernstein extension of `X` by a
space `N` adds to `X` a sequence of clopen copies of `N` for each point, and a clopen copy of `N`
for each countable ordinal. An open set containing `x` contains the sequences of copies over a
neighbourhood of `x`, with finitely many exceptions. It also contains the copies for all countable
ordinals outside a set such that the closure of its image misses the Bernstein set of `x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open OrdinalCombinatorics CoverGames
open LadderTree (I)

universe u v

namespace BernsteinExtension

/-- The Cantor space. -/
abbrev Cantor := ℕ → Bool

/-- The index type of the Bernstein recursion. -/
private abbrev Stage := BernsteinRecursion.Index

open Cardinal in
/-- The countable ordinals embed in the Cantor space with disjoint Bernstein sets outside the
image, one for each point of the Cantor space and one more. -/
theorem exists_pieces : ∃ (P : Option Cantor → Set Cantor) (r : I → Cantor),
    Function.Injective r ∧ (∀ t a, r a ∉ P t) ∧ (∀ s t y, y ∈ P s → y ∈ P t → s = t) ∧
    ∀ t F, IsClosed F → ¬F.Countable → (F ∩ P t).Nonempty := by
  let 𝒞 := {F : Set Cantor // IsClosed F ∧ ¬F.Countable}
  have hpol : PolishSpace Cantor := {}
  have hcantor : #Cantor = continuum := by simp
  have hI : #I ≤ continuum := by
    simpa only [I, RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using aleph_one_le_continuum
  have h𝒞 : #𝒞 ≤ continuum := by
    have hs : #(Set (countableBasis Cantor)) ≤ continuum := by
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero (countable_countableBasis Cantor).le_aleph0
    refine (mk_le_of_injective (f := fun F : 𝒞 ↦
      {b : countableBasis Cantor | b.val ⊆ F.valᶜ}) fun F G h ↦ Subtype.ext ?_).trans hs
    have key (F : 𝒞) : F.valᶜ = ⋃₀ {b ∈ countableBasis Cantor | b ⊆ F.valᶜ} :=
      (isBasis_countableBasis Cantor).open_eq_sUnion' F.property.1.isOpen_compl
    refine compl_injective ((key F).trans (Eq.trans ?_ (key G).symm))
    congr 1
    ext b
    exact and_congr_right fun hb ↦ Set.ext_iff.mp h ⟨b, hb⟩
  have hne : Nonempty (𝒞 × (Option Cantor ⊕ I)) :=
    ⟨⟨univ, isClosed_univ, fun h ↦ by
      have := (mk_univ (α := Cantor)).symm.trans_le h.le_aleph0
      exact (aleph0_lt_continuum.trans_eq hcantor.symm).not_ge this⟩, Sum.inl none⟩
  have hle : #(𝒞 × (Option Cantor ⊕ I)) ≤ #Stage := by
    rw [BernsteinRecursion.cardinal_index, mk_prod, lift_id, lift_id]
    refine (mul_le_mul' h𝒞 ?_).trans (mul_eq_self aleph0_le_continuum).le
    rw [mk_sum, lift_id, lift_id, mk_option, hcantor]
    refine (add_le_add (add_le_add_right (one_le_aleph0.trans aleph0_le_continuum) _) hI).trans ?_
    rw [add_eq_self aleph0_le_continuum, add_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hle
  let g : Stage → 𝒞 × (Option Cantor ⊕ I) := Function.invFun e
  have hg (q) : g (e q) = q := Function.leftInverse_invFun e.injective q
  have hC (a : Stage) : #((g a).1.val) = continuum := by
    refine le_antisymm ((mk_set_le _).trans hcantor.le) ?_
    obtain ⟨f, hf, -, hinj⟩ := (g a).1.property.1.exists_nat_bool_injection_of_not_countable
      (g a).1.property.2
    refine hcantor.symm.le.trans (mk_le_of_injective (f := fun x ↦ ⟨f x, hf ⟨x, rfl⟩⟩) ?_)
    exact fun x y h ↦ hinj (congrArg Subtype.val h)
  let p (a : Stage) : Cantor := (BernsteinRecursion.pairs (fun a ↦ (g a).1.val) hC a).1
  have hp : Function.Injective p := BernsteinRecursion.first_injective _ hC
  have hpm (a) : p a ∈ (g a).1.val := (BernsteinRecursion.pairs_spec _ hC a).1
  let F₀ := (Classical.choice hne).1
  refine ⟨fun t ↦ {y | ∃ F, p (e (F, Sum.inl t)) = y}, fun a ↦ p (e (F₀, Sum.inr a)),
    fun a b h ↦ ?_, ?_, ?_, fun t F hF hF' ↦ ?_⟩
  · simpa using e.injective (hp h)
  · rintro t a ⟨F, h⟩
    simpa using e.injective (hp h)
  · rintro s t _ ⟨F, h⟩ ⟨G, rfl⟩
    have := e.injective (hp h)
    simp only [Prod.mk.injEq, Sum.inl.injEq] at this
    exact this.2
  · refine ⟨_, ?_, ⟨F, hF, hF'⟩, rfl⟩
    have := hpm (e (⟨F, hF, hF'⟩, Sum.inl t))
    rwa [hg] at this

/-- The Bernstein sets. The one with index `none` is not assigned to any point. -/
def piece : Option Cantor → Set Cantor := exists_pieces.choose

/-- The embedding of the countable ordinals in the Cantor space. -/
def code : I → Cantor := exists_pieces.choose_spec.choose

theorem code_injective : Function.Injective code := exists_pieces.choose_spec.choose_spec.1

theorem code_notMem (t : Option Cantor) (a : I) : code a ∉ piece t :=
  exists_pieces.choose_spec.choose_spec.2.1 t a

theorem piece_inj {s t : Option Cantor} {y : Cantor} (hs : y ∈ piece s) (ht : y ∈ piece t) :
    s = t :=
  exists_pieces.choose_spec.choose_spec.2.2.1 s t y hs ht

theorem piece_meets (t : Option Cantor) {F : Set Cantor} (hF : IsClosed F)
    (h : ¬F.Countable) : (F ∩ piece t).Nonempty :=
  exists_pieces.choose_spec.choose_spec.2.2.2 t F hF h

/-! ### Small sets of ordinals -/

/-- A set of ordinals whose image has no closure point in a given Bernstein set. -/
def Small (t : Option Cantor) (S : Set I) : Prop := Disjoint (closure (code '' S)) (piece t)

variable {t : Option Cantor} {S T : Set I}

theorem Small.mono (h : Small t T) (hS : S ⊆ T) : Small t S :=
  h.mono_left (closure_mono (image_mono hS))

theorem Small.union (hS : Small t S) (hT : Small t T) : Small t (S ∪ T) := by
  rw [Small, image_union, closure_union]
  exact hS.union_left hT

theorem small_of_finite (t : Option Cantor) (hS : S.Finite) : Small t S := by
  rw [Small, (hS.image code).isClosed.closure_eq]
  rintro A hA hA' x hx
  obtain ⟨a, -, rfl⟩ := hA hx
  exact code_notMem t a (hA' hx)

theorem not_countable_closure (h : ¬S.Countable) : ¬(closure (code '' S)).Countable := fun hc ↦
  h (countable_of_injective_of_countable_image code_injective.injOn (hc.mono subset_closure))

theorem Small.countable (h : Small t S) : S.Countable := by
  by_contra hS
  obtain ⟨y, hy, hyt⟩ := piece_meets t isClosed_closure (not_countable_closure hS)
  exact disjoint_left.mp h hy hyt

theorem uncountable_index : ¬(univ : Set I).Countable := fun h ↦ by
  obtain ⟨b, hb⟩ := exists_bound_of_countable h
  exact lt_irrefl b (hb (mem_univ b))

/-- A sequence of ordinals whose codes converge into a Bernstein set leaves the small sets. -/
theorem Small.eventually_notMem (h : Small t S) {a : ℕ → I} {y : Cantor}
    (hy : y ∈ piece t) (ha : Tendsto (code ∘ a) atTop (𝓝 y)) : ∀ᶠ n in atTop, a n ∉ S := by
  filter_upwards [ha.eventually (isClosed_closure.isOpen_compl.mem_nhds
    fun hc ↦ disjoint_left.mp h hc hy)] with n hn hS
  exact hn (subset_closure (mem_image_of_mem code hS))

theorem exists_seq_of_mem_closure {y : Cantor} (hy : y ∈ closure (code '' S)) :
    ∃ a : ℕ → I, (∀ n, a n ∈ S) ∧ Tendsto (code ∘ a) atTop (𝓝 y) := by
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hy
  choose a ha he using hu
  exact ⟨a, ha, hlim.congr fun n ↦ (he n).symm⟩

/-- The range of a sequence whose codes converge is small unless the limit is in the Bernstein
set. -/
theorem small_range {a : ℕ → I} {y : Cantor} (ha : Tendsto (code ∘ a) atTop (𝓝 y))
    (hy : y ∉ piece t) : Small t (range a) := by
  refine disjoint_left.mpr fun z hz hzt ↦ ?_
  have hcl := ha.isCompact_insert_range.isClosed
  have := closure_minimal (t := insert y (range (code ∘ a)))
    (by rw [← range_comp]; exact subset_insert _ _) hcl hz
  rcases this with rfl | ⟨n, rfl⟩
  · exact hy hzt
  · exact code_notMem _ _ hzt

/-- A sequence whose codes converge to a point outside the image takes each value finitely
often. -/
theorem finite_fibre {a : ℕ → I} {y : Cantor} (ha : Tendsto (code ∘ a) atTop (𝓝 y))
    (hy : y ∈ piece t) (b : I) : {n | a n = b}.Finite := by
  have := (small_of_finite t (finite_singleton b)).eventually_notMem hy ha
  rw [← Nat.cofinite_eq_atTop] at this
  simpa [Filter.eventually_cofinite] using this

/-- An assignment of points of the Cantor space to the points of a type, injective if possible. -/
def tag {X : Type u} (x : X) : Cantor :=
  open Classical in if h : ∃ f : X → Cantor, Function.Injective f then h.choose x
    else fun _ ↦ false

theorem tag_injective {X : Type u} (h : Cardinal.mk X ≤ Cardinal.continuum) :
    Function.Injective (tag : X → Cantor) := by
  have hf : ∃ f : X → Cantor, Function.Injective f := by
    have : Cardinal.lift.{0} (Cardinal.mk X) ≤ Cardinal.lift.{u} (Cardinal.mk Cantor) := by
      simpa using h
    obtain ⟨e⟩ := Cardinal.lift_mk_le'.mp this
    exact ⟨e, e.injective⟩
  intro x y hxy
  rw [tag, tag, dite_eq_left hf, dite_eq_left hf] at hxy
  exact hf.choose_spec hxy

end BernsteinExtension

open BernsteinExtension

/-- The points of `X` together with a sequence of copies of `N` for each point of `X` and a copy
of `N` for each countable ordinal. -/
inductive BernsteinExtension (X : Type u) (N : Type v) : Type (max u v)
  /-- A point of `X`. -/
  | base (x : X)
  /-- A point of a copy of `N`. -/
  | copy (j : (X × ℕ) ⊕ I) (n : N)

namespace BernsteinExtension

variable {X : Type u} {N : Type v}

/-- The indices of the copies of `N`. -/
abbrev Index (X : Type u) := (X × ℕ) ⊕ I

/-- The indices of the copies not contained in a set. -/
def missed (U : Set (BernsteinExtension X N)) : Set (Index X) := {j | ∃ n, copy j n ∉ U}

theorem missed_mono {U V : Set (BernsteinExtension X N)} (h : U ⊆ V) : missed V ⊆ missed U :=
  fun _ ⟨n, hn⟩ ↦ ⟨n, fun hU ↦ hn (h hU)⟩

theorem missed_inter (U V : Set (BernsteinExtension X N)) :
    missed (U ∩ V) = missed U ∪ missed V := by
  ext j
  simp only [missed, mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union, exists_or]

variable [TopologicalSpace X]

/-- A set of indices that may be omitted by a neighbourhood of a point of `X`. -/
def Thin (x : X) (J : Set (Index X)) : Prop :=
  (∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {q : X × ℕ | q.1 ∈ W ∧ .inl q ∈ J}.Finite) ∧
    Small (some (tag x)) {a | .inr a ∈ J}

theorem Thin.mono {x : X} {J K : Set (Index X)} (h : Thin x K) (hJ : J ⊆ K) : Thin x J := by
  obtain ⟨⟨W, hW, hx, hf⟩, hs⟩ := h
  exact ⟨⟨W, hW, hx, hf.subset fun q hq ↦ ⟨hq.1, hJ hq.2⟩⟩, hs.mono fun a ha ↦ hJ ha⟩

theorem Thin.union {x : X} {J K : Set (Index X)} (h : Thin x J) (k : Thin x K) :
    Thin x (J ∪ K) := by
  obtain ⟨⟨W, hW, hx, hf⟩, hs⟩ := h
  obtain ⟨⟨V, hV, hx', hf'⟩, hs'⟩ := k
  refine ⟨⟨W ∩ V, hW.inter hV, ⟨hx, hx'⟩, (hf.union hf').subset ?_⟩, hs.union hs'⟩
  rintro q ⟨h1, h2 | h2⟩
  · exact Or.inl ⟨h1.1, h2⟩
  · exact Or.inr ⟨h1.2, h2⟩

theorem thin_of_finite (x : X) {J : Set (Index X)} (hJ : J.Finite) : Thin x J :=
  ⟨⟨univ, isOpen_univ, trivial, (hJ.preimage Sum.inl_injective.injOn).subset fun _ hq ↦ hq.2⟩,
    small_of_finite _ (hJ.preimage Sum.inr_injective.injOn)⟩

variable [TopologicalSpace N]

instance : TopologicalSpace (BernsteinExtension X N) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ j, IsOpen (copy j ⁻¹' U)) ∧
    ∀ x, base x ∈ U → Thin x (missed U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun x _ ↦
    (thin_of_finite x finite_empty).mono fun _ ⟨_, h⟩ ↦ (h trivial).elim⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun j ↦ (hU.2.1 j).inter (hV.2.1 j), fun x hx ↦ by
    rw [missed_inter]
    exact (hU.2.2 x hx.1).union (hV.2.2 x hx.2)⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨?_, fun j ↦ ?_, fun x ⟨U, hU, hx⟩ ↦
      ((h U hU).2.2 x hx).mono (missed_mono (subset_sUnion_of_mem hU))⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2.1 j

theorem isOpen_iff {U : Set (BernsteinExtension X N)} : IsOpen U ↔ IsOpen (base ⁻¹' U) ∧
    (∀ j, IsOpen (copy j ⁻¹' U)) ∧ ∀ x, base x ∈ U → Thin x (missed U) := Iff.rfl

theorem continuous_base : Continuous (base : X → BernsteinExtension X N) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem continuous_copy (j : Index X) : Continuous (copy j : N → BernsteinExtension X N) :=
  continuous_def.mpr fun _ hU ↦ hU.2.1 j

/-- The copies with index in a given set. -/
def copies (J : Set (Index X)) : Set (BernsteinExtension X N) := {p | ∃ j ∈ J, ∃ n, p = copy j n}

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem copy_mem_copies {J : Set (Index X)} {j : Index X} {n : N} :
    copy j n ∈ (copies J : Set (BernsteinExtension X N)) ↔ j ∈ J :=
  ⟨fun ⟨_, hi, _, h⟩ ↦ by cases h; exact hi, fun h ↦ ⟨j, h, n, rfl⟩⟩

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem base_notMem_copies {J : Set (Index X)} {x : X} :
    base x ∉ (copies J : Set (BernsteinExtension X N)) := by
  simp [copies]

theorem isOpen_of_subset_copies {U : Set (BernsteinExtension X N)} (h : ∀ x, base x ∉ U)
    (hU : ∀ j, IsOpen (copy j ⁻¹' U)) : IsOpen U :=
  ⟨by convert isOpen_empty (X := X); ext x; simpa using h x, hU, fun x hx ↦ (h x hx).elim⟩

theorem isOpen_copies (J : Set (Index X)) :
    IsOpen (copies J : Set (BernsteinExtension X N)) :=
  isOpen_of_subset_copies (fun _ ↦ base_notMem_copies) fun j ↦ by
    by_cases hj : j ∈ J <;> simp [preimage, hj]

/-- The union of the copies with index in a set is closed if the set is thin for all points. -/
theorem isClosed_copies {J : Set (Index X)} (hJ : ∀ x, Thin x J) :
    IsClosed (copies J : Set (BernsteinExtension X N)) := by
  refine isOpen_compl_iff.mp ⟨?_, fun j ↦ ?_, fun x _ ↦ (hJ x).mono ?_⟩
  · simp [preimage]
  · by_cases hj : j ∈ J <;> simp [preimage, hj]
  · rintro j ⟨n, hn⟩
    simpa using hn

theorem isClopen_copy (j : Index X) : IsClopen (copies {j} : Set (BernsteinExtension X N)) :=
  ⟨isClosed_copies fun x ↦ thin_of_finite x (finite_singleton j), isOpen_copies _⟩

theorem isOpenEmbedding_copy (j : Index X) :
    IsOpenEmbedding (copy j : N → BernsteinExtension X N) := by
  refine .of_continuous_injective_isOpenMap (continuous_copy j) (fun _ _ h ↦ by cases h; rfl)
    fun O hO ↦ isOpen_of_subset_copies (by simp) fun i ↦ ?_
  by_cases h : i = j
  · subst h
    convert hO using 1
    ext n
    simp
  · convert isOpen_empty (X := N) using 1
    ext n
    simp [Ne.symm h]

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem range_copy (j : Index X) :
    range (copy j : N → BernsteinExtension X N) = copies {j} := by
  ext p
  simp [copies, eq_comm]

theorem isClosedEmbedding_copy (j : Index X) :
    IsClosedEmbedding (copy j : N → BernsteinExtension X N) :=
  ⟨(isOpenEmbedding_copy j).isEmbedding, range_copy j ▸ (isClopen_copy j).1⟩

/-- An open set of `X` with its sequences of copies and all copies for countable ordinals. -/
def lift (W : Set X) : Set (BernsteinExtension X N) :=
  base '' W ∪ copies {j | ∀ q, j = .inl q → q.1 ∈ W}

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem base_mem_lift {W : Set X} {x : X} :
    base x ∈ (lift W : Set (BernsteinExtension X N)) ↔ x ∈ W := by
  simp [lift]

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem near_mem_lift {W : Set X} {q : X × ℕ} {n : N} :
    copy (.inl q) n ∈ (lift W : Set (BernsteinExtension X N)) ↔ q.1 ∈ W := by
  simp only [lift, mem_union, mem_image, reduceCtorEq, and_false, exists_false, false_or,
    copy_mem_copies, mem_ofPred_eq]
  exact ⟨fun h ↦ h q rfl, fun h _ hq ↦ by cases hq; exact h⟩

omit [TopologicalSpace X] [TopologicalSpace N] in
@[simp] theorem far_mem_lift {W : Set X} {a : I} {n : N} :
    copy (.inr a) n ∈ (lift W : Set (BernsteinExtension X N)) := by
  simp [lift]

theorem isOpen_lift {W : Set X} (hW : IsOpen W) :
    IsOpen (lift W : Set (BernsteinExtension X N)) := by
  refine ⟨by simpa [preimage] using hW, fun j ↦ ?_, fun x hx ↦
    ⟨⟨W, hW, base_mem_lift.mp hx, ?_⟩, ?_⟩⟩
  · cases j with
    | inl q => by_cases h : q.1 ∈ W <;> simp [preimage, h]
    | inr a => simp [preimage]
  · refine finite_empty.subset ?_
    rintro q ⟨hq, n, hn⟩
    exact hn (near_mem_lift.mpr hq)
  · refine (small_of_finite _ finite_empty).mono ?_
    rintro a ⟨n, hn⟩
    exact hn far_mem_lift

theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → BernsteinExtension X N) := by
  refine ⟨⟨⟨le_antisymm continuous_base.le_induced fun W hW ↦ ?_⟩, fun _ _ h ↦ by cases h; rfl⟩, ?_⟩
  · exact isOpen_induced_iff.mpr ⟨lift W, isOpen_lift hW, by ext; simp⟩
  · convert (isOpen_copies (X := X) (N := N) univ).isClosed_compl
    ext (x | ⟨j, n⟩) <;> simp

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem mem_range_base_or (p : BernsteinExtension X N) :
    p ∈ range (base : X → BernsteinExtension X N) ∨ ∃ j, p ∈ range (copy j : N → _) := by
  cases p with
  | base x => exact Or.inl ⟨x, rfl⟩
  | copy j n => exact Or.inr ⟨j, n, rfl⟩

/-- The retraction onto a copy of `N` that sends all other points to a given point. -/
def toCopy (j : Index X) (n₀ : N) : BernsteinExtension X N → N
  | base _ => n₀
  | copy i n => open Classical in if i = j then n else n₀

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem toCopy_copy (j : Index X) (n₀ : N) :
    Function.LeftInverse (toCopy j n₀) (copy j : N → BernsteinExtension X N) :=
  fun n ↦ by simp [toCopy]

theorem continuous_toCopy (j : Index X) (n₀ : N) :
    Continuous (toCopy j n₀ : BernsteinExtension X N → N) := by
  refine continuous_def.mpr fun O hO ↦ ?_
  by_cases h : n₀ ∈ O
  · convert ((isClosedEmbedding_copy (X := X) j).isClosedMap _ hO.isClosed_compl).isOpen_compl
    ext (x | ⟨i, n⟩)
    · simp [toCopy, h]
    · by_cases hi : i = j
      · subst hi
        simp [toCopy]
      · simp [toCopy, hi, h, Ne.symm hi]
  · convert (isOpenEmbedding_copy (X := X) j).isOpenMap _ hO
    ext (x | ⟨i, n⟩)
    · simp [toCopy, h]
    · by_cases hi : i = j
      · subst hi
        simp [toCopy]
      · simp [toCopy, hi, h, Ne.symm hi]

instance [Nonempty X] : Nonempty (BernsteinExtension X N) := ⟨base (Classical.arbitrary X)⟩

instance [Nonempty N] : Nontrivial (BernsteinExtension X N) := by
  obtain ⟨a, b, h⟩ := exists_pair_ne I
  obtain ⟨n⟩ := ‹Nonempty N›
  exact ⟨copy (.inr a) n, copy (.inr b) n, fun he ↦ h (by cases he; rfl)⟩

open Cardinal in
/-- The extension has at most continuum many points if both spaces do. -/
theorem mk_le_continuum {X N : Type u} (hX : #X ≤ continuum) (hN : #N ≤ continuum) :
    #(BernsteinExtension X N) ≤ continuum := by
  let f : BernsteinExtension X N → X ⊕ (Index X × N)
    | base x => .inl x
    | copy j n => .inr (j, n)
  have hf : Function.Injective f := by
    rintro (x | ⟨j, n⟩) (y | ⟨i, m⟩) h <;> simp_all [f]
  have hI : #I ≤ continuum := by
    simpa only [I, RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using aleph_one_le_continuum
  refine (mk_le_of_injective hf).trans ?_
  simp only [mk_sum, mk_prod, lift_id, lift_uzero, mk_nat, lift_aleph0, Index]
  refine (add_le_add hX (mul_le_mul' (add_le_add (mul_le_mul' hX aleph0_le_continuum)
    (lift_le_continuum.mpr hI)) hN)).trans ?_
  simp

/-! ### Sets of copies meeting compact sets -/

/-- The indices of the copies that meet a set. -/
def met (K : Set (BernsteinExtension X N)) : Set (Index X) := {j | ∃ n, copy j n ∈ K}

omit [TopologicalSpace X] [TopologicalSpace N] in
theorem missed_compl (K : Set (BernsteinExtension X N)) : missed Kᶜ = met K := by
  simp [missed, met]

/-- If a union of copies becomes closed after adding points of `X`, then it contains only finitely
many copies that meet a given compact set containing none of these points. -/
theorem finite_of_isClosed {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {E : Set X}
    {J : Set (Index X)} (hB : IsClosed (base '' E ∪ copies J : Set (BernsteinExtension X N)))
    (hE : ∀ x ∈ E, base x ∉ K) (hJ : J ⊆ met K) : J.Finite := by
  classical
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover
    (fun j : Option J ↦ j.elim (base '' E ∪ copies J)ᶜ fun j ↦ copies {j.val})
    (by rintro (_ | j); exacts [hB.isOpen_compl, isOpen_copies _]) fun p hp ↦ by
      by_cases h : p ∈ base '' E ∪ copies J
      · rcases h with ⟨x, hx, rfl⟩ | ⟨j, hj, n, rfl⟩
        · exact (hE x hx hp).elim
        · exact mem_iUnion.mpr ⟨some ⟨j, hj⟩, by simp⟩
      · exact mem_iUnion.mpr ⟨none, h⟩
  refine ((T.finite_toSet.preimage (Option.some_injective _).injOn).image Subtype.val).subset
    fun j hj ↦ ?_
  obtain ⟨n, hn⟩ := hJ hj
  obtain ⟨i, hi, hin⟩ := mem_iUnion₂.mp (hT hn)
  cases i with
  | none => exact (hin (Or.inr (copy_mem_copies.mpr hj))).elim
  | some i =>
    have : j = i := copy_mem_copies.mp hin
    exact ⟨i, hi, this.symm⟩

/-- If the codes of infinitely many ordinals converge, then the corresponding copies form a closed
set together with the points of `X` to whose Bernstein set the limit belongs, provided that these
form a closed set. -/
theorem isClosed_of_tendsto {a : ℕ → I} {y : Cantor} (ha : Tendsto (code ∘ a) atTop (𝓝 y))
    (hE : IsClosed {x : X | y ∈ piece (some (tag x))}) :
    IsClosed (base '' {x : X | y ∈ piece (some (tag x))} ∪ copies (Sum.inr '' range a) :
      Set (BernsteinExtension X N)) := by
  refine isOpen_compl_iff.mp ⟨?_, fun j ↦ ?_, fun x hx ↦ ⟨⟨univ, isOpen_univ, trivial, ?_⟩, ?_⟩⟩
  · convert hE.isOpen_compl using 1
    ext x
    simp
  · by_cases hj : j ∈ Sum.inr '' range a <;> simp only [preimage, mem_compl_iff, mem_union,
      mem_image, reduceCtorEq, and_false, exists_false, copy_mem_copies, false_or, hj,
      not_true, not_false_iff, ofPred_true, ofPred_false, isOpen_univ, isOpen_empty]
  · refine finite_empty.subset ?_
    rintro q ⟨-, n, hn⟩
    exact hn (by simp)
  · have hy : y ∉ piece (some (tag x)) := fun h ↦ hx (Or.inl ⟨x, h, rfl⟩)
    refine (small_range ha hy).mono ?_
    rintro b ⟨n, hn⟩
    simpa using hn

/-- A compact set meets only countably many of the copies for countable ordinals. -/
theorem countable_met {K : Set (BernsteinExtension X N)} (hK : IsCompact K) :
    {a | .inr a ∈ met K}.Countable := by
  by_contra h
  obtain ⟨y, hy, hyt⟩ := piece_meets none isClosed_closure (not_countable_closure h)
  obtain ⟨a, haK, ha⟩ := exists_seq_of_mem_closure hy
  have hE : {x : X | y ∈ piece (some (tag x))} = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ Option.some_ne_none _ (piece_inj hx hyt)
  have hcl : IsClosed {x : X | y ∈ piece (some (tag x))} := by
    rw [hE]
    exact isClosed_empty
  have hfin := finite_of_isClosed hK (isClosed_of_tendsto (X := X) (N := N) ha hcl)
    (fun x hx ↦ (Option.some_ne_none _ (piece_inj hx hyt)).elim)
    (image_subset_iff.mpr (range_subset_iff.mpr haK))
  refine infinite_univ (α := ℕ) ?_
  have hr : (range a).Finite := hfin.of_finite_image Sum.inr_injective.injOn
  refine (hr.biUnion fun b _ ↦ finite_fibre ha hyt b).subset fun n _ ↦ ?_
  exact mem_biUnion (mem_range_self n) rfl

/-- The extension is not σ-compact. -/
theorem not_sigmaCompactSpace [Nonempty N] : ¬SigmaCompactSpace (BernsteinExtension X N) := by
  intro _
  obtain ⟨n⟩ := ‹Nonempty N›
  refine uncountable_index ((countable_iUnion fun m ↦
    countable_met (isCompact_compactCovering (BernsteinExtension X N) m)).mono fun a _ ↦ ?_)
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((iUnion_compactCovering (BernsteinExtension X N)).symm ▸
    mem_univ (copy (.inr a) n))
  exact mem_iUnion.mpr ⟨m, n, hm⟩

/-- An open set containing a point of `X` contains the copies for all but countably many
ordinals. -/
theorem countable_missed {U : Set (BernsteinExtension X N)} (hU : IsOpen U) {x : X}
    (hx : base x ∈ U) : {a | .inr a ∈ missed U}.Countable := (hU.2.2 x hx).2.countable

/-- If `X` and `N` are nonempty, then the extension is not core-compact. -/
theorem not_coreCompactSpace [Nonempty X] [Nonempty N] :
    ¬CoreCompactSpace (BernsteinExtension X N) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨V, hV, hx, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ (base x) trivial
  have hS : ¬{a : I | (.inr a : Index X) ∉ missed V}.Countable := fun hc ↦ uncountable_index
    ((hc.union (countable_missed hV hx)).mono fun a _ ↦ (em _).symm)
  obtain ⟨y, hy, hyt⟩ := piece_meets none isClosed_closure (not_countable_closure hS)
  obtain ⟨a, haV, ha⟩ := exists_seq_of_mem_closure hy
  have hC (m : ℕ) : IsClosed (copies (Sum.inr '' (a '' Ici m)) :
      Set (BernsteinExtension X N)) := by
    refine isClosed_copies fun z ↦ ⟨⟨univ, isOpen_univ, trivial, ?_⟩, ?_⟩
    · refine finite_empty.subset ?_
      rintro q ⟨-, hq⟩
      simp at hq
    · refine (small_range ha fun h ↦ Option.some_ne_none _ (piece_inj h hyt)).mono ?_
      rintro b ⟨_, ⟨k, _, rfl⟩, hb⟩
      exact ⟨k, Sum.inr_injective hb⟩
  obtain ⟨ℱ, hs, hf, hcov⟩ := hw.2 (range fun m ↦ (copies (Sum.inr '' (a '' Ici m)))ᶜ)
    (by rintro _ ⟨m, rfl⟩; exact (hC m).isOpen_compl) fun p _ ↦ by
      cases p with
      | base z => exact ⟨_, mem_range_self 0, base_notMem_copies⟩
      | copy j k =>
        cases j with
        | inl q => exact ⟨_, mem_range_self 0, by simp⟩
        | inr b =>
          obtain ⟨m, hm⟩ := (finite_fibre ha hyt b).bddAbove
          refine ⟨_, mem_range_self (m + 1), fun hb ↦ ?_⟩
          obtain ⟨_, ⟨k, hk, rfl⟩, he⟩ := copy_mem_copies.mp hb
          exact (Nat.lt_succ_self m).not_ge (le_trans hk (hm (Sum.inr_injective he)))
  obtain ⟨T, rfl⟩ := hf.exists_finset_coe
  have hex : ∀ u ∈ T, ∃ m, (copies (Sum.inr '' (a '' Ici m)))ᶜ = u := fun u hu ↦ hs hu
  choose! g hg using hex
  let M := T.sup g
  have hmem : copy (.inr (a M)) n ∈ V := by_contra fun h ↦ haV M ⟨n, h⟩
  obtain ⟨u, hu, hmu⟩ := hcov hmem
  rw [← hg u hu] at hmu
  exact hmu (copy_mem_copies.mpr ⟨a M, ⟨M, mem_Ici.mpr (Finset.le_sup (f := g) hu), rfl⟩, rfl⟩)

/-- If `X` has two points, then the extension is not Hausdorff. -/
theorem not_t2Space [Nontrivial X] [Nonempty N] : ¬T2Space (BernsteinExtension X N) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨n⟩ := ‹Nonempty N›
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation
    (show (base x : BernsteinExtension X N) ≠ base y from fun h ↦ hxy (by cases h; rfl))
  refine uncountable_index (((countable_missed hU hx).union (countable_missed hV hy)).mono
    fun a _ ↦ ?_)
  by_contra h
  rw [mem_union, not_or] at h
  exact disjoint_left.mp hd (not_not.mp fun hn ↦ h.1 ⟨n, hn⟩) (not_not.mp fun hn ↦ h.2 ⟨n, hn⟩)

/-- Uncountably many codes accumulate at a point of each Bernstein set. -/
theorem exists_condensation (t : Option Cantor) :
    ∃ z ∈ piece t, ∀ W ∈ 𝓝 z, ¬(code ⁻¹' W).Countable := by
  by_contra! h
  let D : Set Cantor := {z | ∀ W ∈ 𝓝 z, ¬(code ⁻¹' W).Countable}
  have hD : IsClosed D := by
    refine isClosed_of_closure_subset fun z hz W hW ↦ ?_
    obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
    obtain ⟨y, hyV, hy⟩ := mem_closure_iff.mp hz V hV hzV
    exact fun hc ↦ hy V (hV.mem_nhds hyV) (hc.mono (preimage_mono hVW))
  have hDc : D.Countable := by
    by_contra hn
    obtain ⟨z, hz, hzp⟩ := piece_meets t hD hn
    obtain ⟨W, hW, hc⟩ := h z hzp
    exact hz W hW hc
  have hloc (z) (hz : z ∈ Dᶜ) : ∃ W ∈ 𝓝 z, (code ⁻¹' W).Countable := by
    by_contra! hn
    exact hz hn
  choose! W hW hWc using hloc
  obtain ⟨t, ht, htD, hcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof Dᶜ).elim_nhds_subcover W hW
  refine uncountable_index (((hDc.preimage code_injective).union
    (ht.biUnion fun z hz ↦ hWc z (htD z hz))).mono fun a _ ↦ ?_)
  by_cases ha : code a ∈ D
  · exact Or.inl ha
  · obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp (hcov ha)
    exact Or.inr (mem_biUnion hz h)

/-- If `X` and `N` are nonempty, then finitely many members of each of a sequence of k-covers of
the extension need not form a k-cover. -/
theorem not_kMenger [Nonempty X] [Nonempty N] :
    ¬Wins .compact .fin .sequence (BernsteinExtension X N) := by
  classical
  rintro ⟨F, _, hw⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n₀⟩ := ‹Nonempty N›
  obtain ⟨z, hz, hcon⟩ := exists_condensation (some (tag x))
  obtain ⟨W, hW⟩ := (𝓝 z).exists_antitone_basis
  let C (a : I) : Set (BernsteinExtension X N) := (copies {.inr a})ᶜ
  have hC {a b : I} (h : C a = C b) : a = b := by
    have := (Set.ext_iff.mp (compl_injective h) (copy (.inr a) n₀)).mp (copy_mem_copies.mpr rfl)
    exact Sum.inr_injective (copy_mem_copies.mp this)
  let U (n : ℕ) : Set (Set (BernsteinExtension X N)) := {u | ∃ a, code a ∈ W n ∧ C a = u}
  have hfree (n : ℕ) {A : Set I} (hA : A.Countable) : ∃ a, code a ∈ W n ∧ a ∉ A := by
    by_contra! h
    exact hcon _ (hW.mem n) (hA.mono h)
  have hU (n : ℕ) : Legal .compact (U n) := by
    refine ⟨?_, ?_, ?_, fun K hK ↦ ?_⟩
    · obtain ⟨a, ha, -⟩ := hfree n countable_empty
      exact ⟨_, a, ha, rfl⟩
    · rintro _ ⟨a, _, rfl⟩
      exact (isClopen_copy _).1.isOpen_compl
    · rintro _ ⟨a, _, he⟩
      have ha : copy (.inr a) n₀ ∈ C a := he ▸ mem_univ _
      exact ha (by simp)
    · obtain ⟨a, ha, hn⟩ := hfree n (countable_met (show IsCompact K from hK))
      refine ⟨_, ⟨a, ha, rfl⟩, ?_⟩
      rintro _ hp ⟨_, rfl, m, rfl⟩
      exact hn ⟨m, hp⟩
  obtain ⟨hs, hc⟩ := hw U hU
  let P (n : ℕ) : Set I := {a | C a ∈ F U n}
  have hP (n) : (P n).Finite := (hs n).2.preimage fun _ _ _ _ h ↦ hC h
  have hnear (n) (a : I) (ha : a ∈ P n) : code a ∈ W n := by
    obtain ⟨b, hb, he⟩ := (hs n).1 ha
    exact hC he ▸ hb
  let g (a : I) : BernsteinExtension X N := copy (.inr a) n₀
  have hK : IsCompact (insert (base x) (g '' ⋃ n, P n)) := by
    refine isCompact_iff_finite_subcover.mpr fun V ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    have hsm := ((ho i).2.2 x hi).2
    obtain ⟨N, -, hN⟩ := hW.toHasBasis.mem_iff.mp (isClosed_closure.isOpen_compl.mem_nhds
      fun hc ↦ disjoint_left.mp hsm hc hz)
    have hf : (insert (base x) (g '' ⋃ n, P n) \ V i).Finite := by
      refine (((finite_Iic N).biUnion fun n _ ↦ hP n).image g).subset ?_
      rintro _ ⟨rfl | ⟨a, ha, rfl⟩, hn⟩
      · exact (hn hi).elim
      obtain ⟨n, ha⟩ := mem_iUnion.mp ha
      refine mem_image_of_mem g (mem_biUnion (by_contra fun h ↦ ?_) ha)
      exact hN (hW.antitone (le_of_not_ge h) (hnear n a ha))
        (subset_closure (mem_image_of_mem code ⟨n₀, hn⟩))
    obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover V ho (sdiff_subset.trans hcov)
    refine ⟨insert i T, fun p hp ↦ ?_⟩
    by_cases h : p ∈ V i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
    · obtain ⟨j, hj, hjp⟩ := mem_iUnion₂.mp (hT ⟨hp, h⟩)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjp⟩
  obtain ⟨u, hu, hKu⟩ := hc _ hK
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  obtain ⟨a, _, rfl⟩ := (hs n).1 hn
  exact hKu (mem_insert_of_mem _ ⟨a, mem_iUnion.mpr ⟨n, hn⟩, rfl⟩)
    (copy_mem_copies.mpr rfl)

end BernsteinExtension

end TopologyByExample
