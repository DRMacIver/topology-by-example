/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.OrdinalProfiles

/-!
# Countable spread and countably compact sets that are not closed

Call a set of ordinals thin if every element has only finitely many predecessors in the set. Let
`X` be the least ordinal of the cardinality of the continuum. Choose for each `β` a free ultrafilter
such that every countably infinite set belongs to the ultrafilters of arbitrarily large `β`. A set
`C` is closed if for every `β` outside `C` the trace of `C` on the predecessors of `β` is covered by
finitely many thin sets and does not belong to the ultrafilter of `β`.

An infinite set `K` contains an infinite thin set, and this has continuum many almost disjoint
infinite subsets. One of them belongs to none of the ultrafilters below a given bound, so all its
subsets are closed below the bound, and `K` is not compact. So compact sets are finite. Every
countably infinite set has arbitrarily large accumulation points, so the complement of a point is
countably compact, and it is not always closed. The predecessors in an uncountable set `D` of some
element of `D` are not covered by finitely many thin sets, so `D` is not discrete.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ThinTraces

/-! ### Thin sets -/

section Thin

variable {A : Type} [LinearOrder A]

/-- Every element has finitely many predecessors in the set. -/
private def Thin (T : Set A) : Prop := ∀ x ∈ T, (T ∩ Iio x).Finite

private theorem Thin.mono {S T : Set A} (hT : Thin T) (h : S ⊆ T) : Thin S := fun x hx ↦
  (hT x (h hx)).subset (inter_subset_inter_left _ h)

private theorem Thin.countable {T : Set A} (hT : Thin T) : T.Countable := by
  refine MapsTo.countable_of_injOn (f := fun x ↦ (T ∩ Iio x).ncard) (mapsTo_univ _ _) ?_
    countable_univ
  have h {x y : A} (hx : x ∈ T) (hy : y ∈ T) (hxy : x < y) :
      (T ∩ Iio x).ncard < (T ∩ Iio y).ncard := by
    refine ncard_lt_ncard ⟨inter_subset_inter_right _ (Iio_subset_Iio hxy.le), fun h ↦ ?_⟩ (hT y hy)
    exact lt_irrefl x (h ⟨hx, hxy⟩).2
  intro x hx y hy hxy
  rcases lt_trichotomy x y with h' | h' | h'
  · exact ((h hx hy h').ne hxy).elim
  · exact h'
  · exact ((h hy hx h').ne hxy.symm).elim

/-- An infinite set of ordinals contains an infinite thin set. -/
private theorem exists_thin [WellFoundedLT A] {K : Set A} (hK : K.Infinite) :
    ∃ T ⊆ K, T.Infinite ∧ Thin T := by
  by_cases h : Thin K
  · exact ⟨K, Subset.rfl, hK, h⟩
  · have hne : {x | (K ∩ Iio x).Infinite}.Nonempty := by
      by_contra h'
      exact h fun x _ ↦ not_infinite.1 fun hx ↦ h' ⟨x, hx⟩
    obtain ⟨x, hx, hm⟩ := wellFounded_lt.has_min _ hne
    refine ⟨K ∩ Iio x, inter_subset_left, hx, fun y hy ↦ ?_⟩
    exact (not_infinite.1 fun h ↦ hm y h hy.2).subset (inter_subset_inter_left _ inter_subset_left)

/-- The sets covered by finitely many thin sets. -/
private def Covered (S : Set A) : Prop :=
  ∃ 𝓣 : Set (Set A), 𝓣.Finite ∧ (∀ T ∈ 𝓣, Thin T) ∧ S ⊆ ⋃₀ 𝓣

private theorem Covered.mono {S S' : Set A} (h : Covered S) (hS : S' ⊆ S) : Covered S' := by
  obtain ⟨𝓣, h₁, h₂, h₃⟩ := h
  exact ⟨𝓣, h₁, h₂, hS.trans h₃⟩

private theorem Covered.union {S S' : Set A} (h : Covered S) (h' : Covered S') :
    Covered (S ∪ S') := by
  obtain ⟨𝓣, h₁, h₂, h₃⟩ := h
  obtain ⟨𝓣', h₁', h₂', h₃'⟩ := h'
  refine ⟨𝓣 ∪ 𝓣', h₁.union h₁', fun T hT ↦ hT.elim (h₂ T) (h₂' T), ?_⟩
  rw [sUnion_union]
  exact union_subset_union h₃ h₃'

private theorem Thin.covered {T : Set A} (h : Thin T) : Covered T :=
  ⟨{T}, finite_singleton T, by simpa, by simp⟩

/-- The predecessors of some element of an uncountable set are not covered. -/
private theorem exists_not_covered {D : Set A} (hD : ¬ D.Countable) :
    ∃ x ∈ D, ¬ Covered (D ∩ Iio x) := by
  by_contra hcon
  push Not at hcon
  have hcount (x) (hx : x ∈ D) : (D ∩ Iio x).Countable := by
    obtain ⟨𝓣, h₁, h₂, h₃⟩ := hcon x hx
    exact (h₁.countable.sUnion fun T hT ↦ (h₂ T hT).countable).mono h₃
  -- for each number of thin sets some initial part is not covered, even up to finite sets
  have key (n : ℕ) : ∃ x ∈ D, ∀ 𝓣 : Set (Set A), 𝓣.Finite → 𝓣.ncard ≤ n → (∀ T ∈ 𝓣, Thin T) →
      ((D ∩ Iio x) \ ⋃₀ 𝓣).Infinite := by
    induction n with
    | zero =>
      obtain ⟨x, hx, hxD⟩ : ∃ x ∈ D, (D ∩ Iio x).Infinite := by
        by_contra h
        push Not at h
        exact hD (Thin.countable fun x hx ↦ h x hx)
      refine ⟨x, hx, fun 𝓣 h𝓣 hn _ ↦ ?_⟩
      rw [(ncard_eq_zero h𝓣).1 (Nat.le_zero.1 hn), sUnion_empty, sdiff_empty]
      exact hxD
    | succ n ih =>
      obtain ⟨x, hx, hxn⟩ := ih
      obtain ⟨y, hy, hyD⟩ : ∃ y ∈ D, (D ∩ Ici x ∩ Iio y).Infinite := by
        by_contra h
        push Not at h
        have h₁ : (D ∩ Ici x).Countable :=
          Thin.countable fun y hy ↦ h y hy.1
        refine hD (((hcount x hx).union h₁).mono fun z hz ↦ ?_)
        rcases lt_or_ge z x with h | h
        · exact Or.inl ⟨hz, h⟩
        · exact Or.inr ⟨hz, h⟩
      refine ⟨y, hy, fun 𝓣 h𝓣 hn hT hfin ↦ ?_⟩
      have hxy : D ∩ Iio x ⊆ D ∩ Iio y := by
        refine inter_subset_inter_right _ (Iio_subset_Iio ?_)
        obtain ⟨z, hz, hzy⟩ := hyD.nonempty
        exact hz.2.trans hzy.le
      obtain ⟨z, hz, hz'⟩ := (hyD.sdiff hfin).nonempty
      have hzT : z ∈ ⋃₀ 𝓣 := by_contra fun h ↦ hz' ⟨⟨hz.1.1, hz.2⟩, h⟩
      obtain ⟨T, hT𝓣, hzT⟩ := hzT
      refine hxn (𝓣 \ {T}) (h𝓣.subset sdiff_subset) ?_ (fun S hS ↦ hT S hS.1) ?_
      · rw [ncard_sdiff_singleton_of_mem hT𝓣]
        omega
      · refine (hfin.union (hT T hT𝓣 z hzT)).subset fun w hw ↦ ?_
        by_cases hwT : w ∈ T
        · exact Or.inr ⟨hwT, hw.1.2.trans_le hz.1.2⟩
        · refine Or.inl ⟨hxy hw.1, ?_⟩
          rintro ⟨S, hS, hwS⟩
          refine hw.2 ⟨S, ⟨hS, ?_⟩, hwS⟩
          rintro rfl
          exact hwT hwS
  choose x hx hxn using key
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ D, ∀ n, x n ≤ y := by
    by_contra h
    push Not at h
    refine hD ((countable_iUnion fun n ↦ hcount (x n) (hx n)).mono fun y hy ↦ ?_)
    obtain ⟨n, hn⟩ := h y hy
    exact mem_iUnion.2 ⟨n, hy, hn⟩
  obtain ⟨𝓣, h₁, h₂, h₃⟩ := hcon y hy
  refine hxn _ 𝓣 h₁ le_rfl h₂ (finite_empty.subset fun z hz ↦ hz.2 (h₃ ⟨hz.1.1, ?_⟩))
  exact hz.1.2.trans_le (hyx _)

end Thin

/-! ### Almost disjoint subsets -/

private def pre (η : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map η

private theorem pre_eq {η θ : ℕ → Bool} {m n : ℕ} (h : pre η m = pre θ n) :
    m = n ∧ ∀ i < m, η i = θ i := by
  have h₁ : m = n := by simpa [pre] using congrArg List.length h
  subst h₁
  exact ⟨rfl, fun i hi ↦ List.map_inj_left.1 h i (List.mem_range.2 hi)⟩

/-- An infinite set has continuum many infinite subsets with finite pairwise intersections. -/
private theorem exists_almostDisjoint {A : Type} {T : Set A} (hT : T.Infinite) :
    ∃ F : (ℕ → Bool) → Set A, (∀ η, F η ⊆ T ∧ (F η).Infinite) ∧
      ∀ η θ, η ≠ θ → (F η ∩ F θ).Finite := by
  set g : List Bool → A := fun l ↦ (hT.natEmbedding T (Encodable.encode l) : A)
  have hg : Function.Injective g :=
    Subtype.val_injective.comp ((hT.natEmbedding T).injective.comp Encodable.encode_injective)
  refine ⟨fun η ↦ range fun n ↦ g (pre η n), fun η ↦ ⟨?_, ?_⟩, fun η θ hne ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hT.natEmbedding T _).property
  · exact infinite_range_of_injective fun _ _ h ↦ (pre_eq (hg h)).1
  · obtain ⟨m, hm⟩ := Function.ne_iff.1 hne
    refine ((finite_Iic m).image fun n ↦ g (pre η n)).subset ?_
    rintro x ⟨⟨n, hn⟩, k, hk⟩
    refine ⟨n, mem_Iic.2 (not_lt.1 fun hmn ↦ hm ?_), hn⟩
    exact (pre_eq (hg (hn.trans hk.symm))).2 m hmn

/-! ### The space -/

private abbrev X : Type := (𝔠 : Cardinal.{0}).ord.ToType

private theorem mk_X : #X = 𝔠 := mk_ord_toType _

private instance : Infinite X := by
  rw [← aleph0_le_mk_iff, mk_X]
  exact aleph0_le_continuum

private theorem mk_Iic_lt (α : X) : #(Iic α) < 𝔠 := by
  have h₁ : #(Iio α) < 𝔠 := by simpa using Cardinal.mk_Iio_lt α (by simp)
  rw [← insert_Iio]
  refine (mk_insert_le).trans_lt (add_lt_of_lt aleph0_le_continuum h₁ ?_)
  exact one_lt_aleph0.trans aleph0_lt_continuum

private theorem exists_bound {S : Set X} (hS : S.Countable) : ∃ α, ∀ x ∈ S, x ≤ α := by
  have hcof : ¬ IsCofinal S := fun hcof ↦
    (InitialOrdinal.continuum_cof.trans_le (by
      simpa only [Ordinal.cof_toType] using Order.cof_le hcof)).not_ge
        (le_aleph0_iff_set_countable.2 hS)
  rw [IsCofinal] at hcof
  push Not at hcof
  obtain ⟨α, hα⟩ := hcof
  exact ⟨α, fun x hx ↦ (hα x hx).le⟩

private abbrev Sets : Type := {S : Set X // S.Countable ∧ S.Infinite}

private theorem exists_list : Nonempty (X ≃ X × Sets) := by
  rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_X]
  have h : #Sets ≤ 𝔠 := by
    refine (mk_le_of_surjective (f := fun s : {s : ℕ → X // Function.Injective s} ↦
      (⟨range s.val, countable_range _, infinite_range_of_injective s.property⟩ : Sets))
        ?_).trans ?_
    · rintro ⟨S, hS, hSi⟩
      have := hS.to_subtype
      have := hSi.to_subtype
      obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := S)
      exact ⟨⟨fun n ↦ e n, Subtype.val_injective.comp e.injective⟩,
        Subtype.ext ((e.surjective.range_comp Subtype.val).trans Subtype.range_val)⟩
    · refine (mk_subtype_le _).trans ?_
      rw [← power_def, mk_X, mk_nat, continuum_power_aleph0]
  have hne : Nonempty Sets := ⟨⟨range (Infinite.natEmbedding X), countable_range _,
    infinite_range_of_injective (Infinite.natEmbedding X).injective⟩⟩
  exact (mul_eq_left aleph0_le_continuum h (mk_ne_zero _)).symm

private noncomputable def list : X ≃ X × Sets := exists_list.some

private theorem exists_ultrafilter (β : X) : ∃ p : Ultrafilter X, ((p : Filter X) ≤ cofinite) ∧
    (list β).2.val ∈ p := by
  have : NeBot (cofinite ⊓ 𝓟 (list β).2.val) := (list β).2.property.2.cofinite_inf_principal_neBot
  refine ⟨Ultrafilter.of (cofinite ⊓ 𝓟 ((list β).2 : Set X)),
    (Ultrafilter.of_le _).trans inf_le_left, ?_⟩
  exact (Ultrafilter.of_le _).trans inf_le_right (mem_principal_self _)

private noncomputable def p (β : X) : Ultrafilter X := (exists_ultrafilter β).choose

private theorem notMem_of_finite {β : X} {S : Set X} (h : S.Finite) : S ∉ p β := fun hS ↦
  (p β).compl_notMem_iff.2 hS ((exists_ultrafilter β).choose_spec.1 h.compl_mem_cofinite)

/-- Every countably infinite set lies below, and in the ultrafilter of, arbitrarily large points. -/
private theorem exists_limit {S : Set X} (hS : S.Countable) (hSi : S.Infinite) (γ : X) :
    ∃ β, γ < β ∧ S ⊆ Iio β ∧ S ∈ p β := by
  obtain ⟨α, hα⟩ := exists_bound hS
  by_contra h
  push Not at h
  have h' (ξ : X) : list.symm (ξ, ⟨S, hS, hSi⟩) ∈ Iic (max α γ) := by
    by_contra hξ
    rw [mem_Iic, not_le, max_lt_iff] at hξ
    refine h _ hξ.2 (fun x hx ↦ (hα x hx).trans_lt hξ.1) ?_
    have h₁ : ((list (list.symm (ξ, ⟨S, hS, hSi⟩))).2 : Set X) = S := by
      rw [Equiv.apply_symm_apply]
    exact mem_of_superset (exists_ultrafilter (list.symm (ξ, ⟨S, hS, hSi⟩))).choose_spec.2 h₁.le
  have hinj : Function.Injective fun ξ ↦ (⟨_, h' ξ⟩ : Iic (max α γ)) := fun ξ ζ h ↦ by
    have := list.symm.injective (congrArg Subtype.val h)
    exact congrArg Prod.fst this
  exact ((mk_X ▸ mk_le_of_injective hinj).trans_lt (mk_Iic_lt _)).false

@[implicit_reducible]
private noncomputable def top : TopologicalSpace X :=
  .ofClosed {C | ∀ β ∉ C, Covered (C ∩ Iio β) ∧ C ∩ Iio β ∉ p β}
    (fun β _ ↦ by
      rw [empty_inter]
      exact ⟨⟨∅, finite_empty, by simp, empty_subset _⟩, notMem_of_finite finite_empty⟩)
    (fun 𝓒 h β hβ ↦ by
      rw [mem_sInter] at hβ
      push Not at hβ
      obtain ⟨C, hC, hβC⟩ := hβ
      have hsub : ⋂₀ 𝓒 ∩ Iio β ⊆ C ∩ Iio β := inter_subset_inter_left _ (sInter_subset_of_mem hC)
      exact ⟨(h hC β hβC).1.mono hsub, fun hp ↦ (h hC β hβC).2 (mem_of_superset hp hsub)⟩)
    fun C hC D hD β hβ ↦ by
      rw [mem_union, not_or] at hβ
      rw [union_inter_distrib_right]
      refine ⟨(hC β hβ.1).1.union (hD β hβ.2).1, fun hp ↦ ?_⟩
      exact (Ultrafilter.union_mem_iff.1 hp).elim (hC β hβ.1).2 (hD β hβ.2).2

private noncomputable instance : TopologicalSpace X := top

private theorem isClosed_iff {C : Set X} :
    IsClosed C ↔ ∀ β ∉ C, Covered (C ∩ Iio β) ∧ C ∩ Iio β ∉ p β := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | ∀ β ∉ C, Covered (C ∩ Iio β) ∧ C ∩ Iio β ∉ p β} ↔ _
  rw [compl_compl]
  rfl

private theorem isClosed_of_finite {C : Set X} (hC : C.Finite) : IsClosed C :=
  isClosed_iff.2 fun _ _ ↦ ⟨Thin.covered fun _ _ ↦ (hC.subset inter_subset_left).subset
    inter_subset_left, notMem_of_finite (hC.subset inter_subset_left)⟩

/-- Compact sets are finite. -/
private theorem finite_of_isCompact {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  have hopen (α : X) : IsOpen (Iic α) := by
    rw [← isClosed_compl_iff, compl_Iic, isClosed_iff]
    intro β hβ
    have : Ioi α ∩ Iio β = ∅ := eq_empty_of_forall_notMem fun x hx ↦
      hβ (mem_Ioi.2 (lt_trans hx.1 hx.2))
    rw [this]
    exact ⟨⟨∅, finite_empty, by simp, empty_subset _⟩, notMem_of_finite finite_empty⟩
  obtain ⟨α, hα⟩ : ∃ α, K ⊆ Iic α := by
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun α ↦ Iic α) hopen
      fun x _ ↦ mem_iUnion.2 ⟨x, mem_Iic.2 le_rfl⟩
    obtain ⟨α, hα⟩ := exists_bound t.countable_toSet
    exact ⟨α, fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht hx)
      exact le_trans hxy (hα y hy)⟩
  obtain ⟨T, hTK, hTi, hT⟩ := exists_thin hinf
  obtain ⟨F, hF, hFd⟩ := exists_almostDisjoint hTi
  obtain ⟨η, hη⟩ : ∃ η, ∀ β ≤ α, F η ∉ p β := by
    by_contra h
    push Not at h
    choose β hβ hβF using h
    have hinj : Function.Injective fun η ↦ (⟨β η, hβ η⟩ : Iic α) := fun η θ h ↦ by
      by_contra hne
      refine notMem_of_finite (β := β η) (hFd η θ hne) (inter_mem (hβF η) ?_)
      have h' : β η = β θ := congrArg Subtype.val h
      exact h' ▸ hβF θ
    have h₁ := (mk_le_of_injective hinj).trans_lt (mk_Iic_lt α)
    simp at h₁
  have hcl (S : Set X) (hS : S ⊆ F η) : IsClosed (S ∪ Ioi α) := by
    refine isClosed_iff.2 fun β hβ ↦ ?_
    rw [mem_union, not_or, mem_Ioi, not_lt] at hβ
    have hsub : (S ∪ Ioi α) ∩ Iio β ⊆ F η := by
      rintro x ⟨hx | hx, hxβ⟩
      · exact hS hx
      · exact (lt_irrefl _ (hx.trans (hxβ.trans_le hβ.2))).elim
    exact ⟨(hT.mono (hsub.trans (hF η).1)).covered, fun h ↦ hη β hβ.2 (mem_of_superset h hsub)⟩
  obtain ⟨a₀, ha₀⟩ := (hF η).2.nonempty
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun a : F η ↦ (F η \ {a.val} ∪ Ioi α)ᶜ)
    (fun a ↦ (hcl _ sdiff_subset).isOpen_compl) fun x hx ↦ by
      by_cases hxF : x ∈ F η
      · refine mem_iUnion.2 ⟨⟨x, hxF⟩, ?_⟩
        rintro (h | h)
        · exact h.2 rfl
        · exact not_lt_of_ge (mem_Iic.1 (hα hx)) (mem_Ioi.1 h)
      · refine mem_iUnion.2 ⟨⟨a₀, ha₀⟩, ?_⟩
        rintro (h | h)
        · exact hxF h.1
        · exact not_lt_of_ge (mem_Iic.1 (hα hx)) (mem_Ioi.1 h)
  refine (hF η).2 ((t.finite_toSet.image Subtype.val).subset fun a ha ↦ ?_)
  obtain ⟨b, hb, hab⟩ := mem_iUnion₂.1 (ht (hTK ((hF η).1 ha)))
  refine ⟨b, hb, ?_⟩
  by_contra hne
  exact hab (Or.inl ⟨ha, fun h ↦ hne h.symm⟩)

private instance : KCSpace X := ⟨fun _ hK ↦ isClosed_of_finite (finite_of_isCompact hK)⟩

private instance : CountableSpread X := by
  refine ⟨fun D hD ↦ by_contra fun hDc ↦ ?_⟩
  obtain ⟨β, hβ, hβD⟩ := exists_not_covered hDc
  obtain ⟨C, hC, hCD⟩ := isDiscrete_iff_forall_mem_exists_isClosed.1 hD (D \ {β}) sdiff_subset
  have hβC : β ∉ C := fun h ↦ (hCD ▸ ⟨h, hβ⟩ : β ∈ D \ {β}).2 rfl
  refine hβD ((isClosed_iff.1 hC β hβC).1.mono fun x hx ↦ ⟨?_, hx.2⟩)
  exact (hCD ▸ ⟨hx.1, hx.2.ne⟩ : x ∈ C ∩ D).1

private theorem not_stronglyKC : ¬ StronglyKCSpace X := by
  intro h
  obtain ⟨T, -, hTi, hT⟩ := exists_thin (infinite_univ (α := X))
  obtain ⟨β, -, hTβ, hTp⟩ := exists_limit hT.countable hTi (Classical.arbitrary X)
  have hclosed := h.out {β}ᶜ (isCountablyCompact_iff_seq_clusterPt.2 fun x hxβ ↦ ?_)
  · refine (isClosed_iff.1 hclosed β fun h ↦ h rfl).2 (mem_of_superset hTp fun y hy ↦ ?_)
    exact ⟨(hTβ hy).ne, hTβ hy⟩
  · by_cases hx : (range x).Finite
    · have hc := (hx.subset (inter_subset_left (t := {β}ᶜ))).isCompact
      obtain ⟨a, ha, h⟩ := hc.exists_mapClusterPt (f := atTop) (u := x)
        (tendsto_principal.2 (hxβ.mono fun n hn ↦ ⟨mem_range_self n, hn⟩))
      exact ⟨a, ha.2, h⟩
    · obtain ⟨γ, hγ, hxγ, hxp⟩ := exists_limit (countable_range x) hx β
      refine ⟨γ, hγ.ne', mapClusterPt_iff_frequently.2 fun U hU ↦ ?_⟩
      obtain ⟨W, hWU, hW, hγW⟩ := mem_nhds_iff.1 hU
      have hC := (isClosed_iff.1 hW.isClosed_compl γ fun h ↦ h hγW).2
      intro hfin
      have hfin' : (x '' {n | x n ∈ U}).Finite := by
        refine Finite.image _ ?_
        rw [← Nat.cofinite_eq_atTop] at hfin
        simpa [Filter.Eventually, mem_cofinite, compl_def] using hfin
      refine (Ultrafilter.union_mem_iff.1 (mem_of_superset hxp ?_)).elim
        (notMem_of_finite hfin') hC
      rintro _ ⟨n, rfl⟩
      by_cases hn : x n ∈ W
      · exact Or.inl ⟨n, hWU hn, rfl⟩
      · exact Or.inr ⟨hn, hxγ (mem_range_self n)⟩

open FrontierMined in
/-- A space of countable spread in which compact sets are closed can have a countably compact set
that is not closed. -/
theorem op11489 : RankedTriple0954 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_stronglyKC⟩

end TopologyByExample.OpenProblems.Resolved.ThinTraces
