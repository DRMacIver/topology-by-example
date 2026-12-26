/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.OpenProblems.Resolved.CantorMatching
import TopologyByExample.OpenProblems.Resolved.LadderPoints
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.SecondCountableDispersion

/-!
# A line with isolated points and Lindelöf finite powers

A closed subset of a finite power of the real line is called thin if it is covered by countably
many hyperplanes on which one coordinate is constant. By Mycielski's theorem a closed set that is
not thin contains a Cantor set on which all coordinates are injective. By recursion of length
continuum there is an uncountable set `A` of reals such that every closed set that is not thin has a
point with no coordinate in `A`.

Refine the topology of the real line by making the points of `A` isolated. The diagonal of the new
space is a `G_δ`-set, and `A` is an uncountable discrete subspace. All finite powers are Lindelöf:
countably many members of an open cover contain all points with no coordinate in `A` except those of
a thin set, and the hyperplanes are homeomorphic to lower powers. By a theorem of Gerlits and Nagy
every open ω-cover has a countable ω-subcover.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MixedLines

/-- The set is covered by countably many hyperplanes with one constant coordinate. -/
@[expose] def Thin {n : ℕ} (F : Set (Fin (n + 1) → ℝ)) : Prop :=
  ∃ S : Fin (n + 1) → Set ℝ, (∀ i, (S i).Countable) ∧ ∀ x ∈ F, ∃ i, x i ∈ S i

/-- Every closed set all of whose points have a coordinate in `A` is thin. -/
@[expose] def Good (A : Set ℝ) : Prop :=
  ∀ (n : ℕ) (F : Set (Fin (n + 1) → ℝ)), IsClosed F → (∀ x ∈ F, ∃ i, x i ∈ A) → Thin F

section Recursion

private theorem exists_avoiding {n : ℕ} {F : Set (Fin (n + 1) → ℝ)} (hF : IsClosed F)
    (hn : ¬ Thin F) {Z : Set ℝ} (hZ : #Z < continuum) : ∃ x ∈ F, ∀ i, x i ∉ Z := by
  have : PolishSpace F := hF.polishSpace
  rcases SharpGraphs.fibres_or_cantor (fun (i : Fin (n + 1)) (x : F) ↦ x.val i)
    (fun i ↦ (continuous_apply i).comp continuous_subtypeVal) with ⟨S, hS, h⟩ | ⟨G, -, hG⟩
  · exact (hn ⟨S, hS, fun x hx ↦ h ⟨x, hx⟩⟩).elim
  by_contra! h
  choose i hi using fun s : ℕ → Bool ↦ h (G s) (G s).property
  let f (s : ℕ → Bool) : Fin (n + 1) × Z := (i s, ⟨_, hi s⟩)
  have hf : Function.Injective f := fun s t hst ↦ by
    have h₁ : i s = i t := congrArg Prod.fst hst
    have h₂ : (G s).val (i s) = (G t).val (i t) := congrArg (fun z ↦ z.2.val) hst
    rw [← h₁] at h₂
    exact hG _ h₂
  have hle := mk_le_of_injective hf
  have hc : #(ℕ → Bool) = continuum := by simp
  rw [hc, ← mul_def] at hle
  exact hle.not_gt (mul_lt_of_lt aleph0_le_continuum
    ((lt_aleph0_of_finite _).trans_le aleph0_le_continuum) hZ)

/-- The closed sets that are not thin, in all finite powers. -/
private def Task : Type := {t : Σ n : ℕ, Set (Fin (n + 1) → ℝ) // IsClosed t.2 ∧ ¬ Thin t.2}

private instance {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    WeightAtMostContinuum X := by
  obtain ⟨B, hB, -, h⟩ := TopologicalSpace.exists_countable_basis X
  exact ⟨B, h, (mk_le_aleph0_iff.mpr hB.to_subtype).trans aleph0_le_continuum⟩

private theorem mk_task : #Task ≤ continuum := by
  refine (mk_subtype_mono fun t h ↦ h.1).trans ?_
  let f (t : {t : Σ n : ℕ, Set (Fin (n + 1) → ℝ) // IsClosed t.2}) :
      Σ n : ℕ, {U : Set (Fin (n + 1) → ℝ) | IsOpen U} := ⟨t.val.1, _, t.property.isOpen_compl⟩
  have hf : Function.Injective f := by
    rintro ⟨⟨n, s⟩, hs⟩ ⟨⟨m, t⟩, ht⟩ h
    obtain rfl : n = m := congrArg Sigma.fst h
    have h' := congrArg Subtype.val (eq_of_heq (Sigma.mk.inj h).2)
    exact Subtype.ext (congrArg (Sigma.mk n) (compl_injective h'))
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_sigma]
  calc Cardinal.sum (fun n : ℕ ↦ #{U : Set (Fin (n + 1) → ℝ) | IsOpen U})
      ≤ Cardinal.sum fun _ : ℕ ↦ continuum.{0} := sum_le_sum _ _ fun n ↦
        mk_isOpen_le_continuum_of_hereditarilyLindelof
    _ = continuum := by simp

/-- There is a set of reals of cardinality continuum that meets all points only of thin closed
sets. -/
theorem exists_good : ∃ A : Set ℝ, #A = continuum ∧ Good A := by
  classical
  let I : Type := continuum.{0}.ord.ToType
  have hI : #I = continuum := by simp [I]
  have hseg (a : I) : #(Iio a) < continuum := (mk_Iio_lt a (by simp [I])).trans_eq hI
  have : Nonempty Task := by
    refine ⟨⟨⟨0, univ⟩, isClosed_univ, fun ⟨S, hS, h⟩ ↦ ?_⟩⟩
    refine not_countable_univ (α := ℝ) ((hS 0).mono fun x _ ↦ ?_)
    obtain ⟨i, hi⟩ := h (fun _ ↦ x) trivial
    rwa [Fin.eq_zero i] at hi
  obtain ⟨f, hf⟩ : ∃ f : I → Task, Function.Surjective f := by
    obtain ⟨g⟩ := le_def _ _ |>.mp (mk_task.trans hI.ge)
    exact ⟨_, Function.invFun_surjective g.injective⟩
  let P (x : I → Set ℝ × ℝ) (a : I) (u : Set ℝ × ℝ) : Prop :=
    (∃ y ∈ (f a).val.2, u.1 = range y) ∧ (∀ b < a, (x b).2 ∉ u.1) ∧ u.2 ∉ u.1 ∧
      ∀ b < a, u.2 ∉ insert (x b).2 (x b).1
  obtain ⟨x, hx⟩ := LadderPoints.exists_recursive P (fun x y a u h hu ↦
    ⟨hu.1, fun b hb ↦ h b hb ▸ hu.2.1 b hb, hu.2.2.1, fun b hb ↦ h b hb ▸ hu.2.2.2 b hb⟩)
    fun x a h ↦ by
      have hZ : #((fun b ↦ (x b).2) '' Iio a) < continuum := mk_image_le.trans_lt (hseg a)
      obtain ⟨y, hy, hyZ⟩ := exists_avoiding (f a).property.1 (f a).property.2 hZ
      let W : Set ℝ := range y ∪ ⋃ b : Iio a, insert (x b).2 (x b).1
      have hW : #W < continuum := by
        refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
          (((finite_range y).lt_aleph0).trans_le aleph0_le_continuum) ?_)
        refine (mk_iUnion_le _).trans_lt (lt_of_le_of_lt (mul_le_mul_right (ciSup_le' (a := ℵ₀)
          fun b ↦ ?_) _) (mul_lt_of_lt aleph0_le_continuum (hseg a) aleph0_lt_continuum))
        obtain ⟨⟨z, -, hz⟩, -⟩ := h b.val b.property
        rw [hz]
        exact ((finite_range z).insert _).lt_aleph0.le
      obtain ⟨r, hr⟩ : ∃ r, r ∉ W := by
        by_contra! hall
        rw [eq_univ_of_forall hall, mk_univ, mk_real] at hW
        exact hW.false
      refine ⟨(range y, r), ⟨y, hy, rfl⟩, ?_, fun h' ↦ hr (Or.inl h'),
        fun b hb h' ↦ hr (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, h'⟩))⟩
      rintro b hb ⟨i, hi⟩
      exact hyZ i ⟨b, hb, hi.symm⟩
  refine ⟨range fun a ↦ (x a).2, ?_, fun n F hF h ↦ ?_⟩
  · have hi : Function.Injective fun a ↦ (x a).2 := by
      intro a b hab
      rcases lt_trichotomy a b with h | h | h
      · exact ((hx b).2.2.2 a h (Or.inl hab.symm)).elim
      · exact h
      · exact ((hx a).2.2.2 b h (Or.inl hab)).elim
    rw [mk_range_eq _ hi, hI]
  · by_contra hn
    obtain ⟨a, ha⟩ := hf ⟨⟨n, F⟩, hF, hn⟩
    have key (t : Task) (ht : f a = t) : ∃ y ∈ t.val.2, (x a).1 = range y := by
      subst ht
      exact (hx a).1
    obtain ⟨y, hy, hyr⟩ := key _ ha
    obtain ⟨-, h₁, h₂, -⟩ := hx a
    obtain ⟨i, b, hb⟩ := h y hy
    have hm : (x b).2 ∈ (x a).1 := hyr ▸ ⟨i, hb.symm⟩
    rcases lt_trichotomy b a with h' | rfl | h'
    · exact h₁ b h' hm
    · exact h₂ hm
    · exact (hx b).2.2.2 a h' (Or.inr hm)

end Recursion

section Space

/-- The real line in which the points of `A` are isolated. -/
private structure Pt (A : Set ℝ) : Type where
  /-- The underlying real number. -/
  val : ℝ

variable {A : Set ℝ}

private theorem Pt.ext' {x y : Pt A} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

/-- Every point outside `A` has a usual neighbourhood inside an open set. -/
private instance : TopologicalSpace (Pt A) where
  IsOpen s := ∀ x ∈ s, x.val ∉ A → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ Pt.val ⁻¹' U ⊆ s
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter s t hs ht x hx hb := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1 hb
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2 hb
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy ↦ ⟨hUs hy.1, hVt hy.2⟩⟩
  isOpen_sUnion S hS _ hx hb := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS _ hxs hb
    exact ⟨U, hU, hxU, hUs.trans (subset_sUnion_of_mem hsS)⟩

private theorem continuous_val : Continuous (Pt.val : Pt A → ℝ) :=
  ⟨fun U hU _ hx _ ↦ ⟨U, hU, hx, subset_rfl⟩⟩

private theorem isGδ_diagonal : IsGδ (diagonal (Pt A)) := by
  have h : IsGδ (diagonal ℝ) := isClosed_diagonal.isGδ
  convert h.preimage (continuous_val.prodMap continuous_val) using 1
  ext ⟨x, y⟩
  exact ⟨fun h ↦ congrArg Pt.val h, fun h ↦ Pt.ext' h⟩

private theorem lindelof (hA : Good A) : ∀ n : ℕ, LindelofSpace (Fin n → Pt A)
  | 0 => inferInstance
  | n + 1 => by
    have ih := lindelof hA n
    have hyp (i : Fin (n + 1)) (c : Pt A) : IsLindelof {z : Fin (n + 1) → Pt A | z i = c} := by
      have hc : Continuous fun z : Fin n → Pt A ↦
          (i.insertNth c z : Fin (n + 1) → Pt A) :=
        Continuous.finInsertNth i continuous_const continuous_id
      convert isLindelof_range hc using 1
      ext z
      refine ⟨fun h ↦ ⟨i.removeNth z, ?_⟩, ?_⟩
      · subst h
        exact i.insertNth_self_removeNth z
      · rintro ⟨w, rfl⟩
        exact i.insertNth_apply_same _ _
    refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
    have hb (x : {x : Fin (n + 1) → Pt A // ∀ i, (x i).val ∉ A}) : ∃ j, ∃ V : Set (Fin (n + 1) → ℝ),
        IsOpen V ∧ (fun i ↦ (x.val i).val) ∈ V ∧
          ∀ z : Fin (n + 1) → Pt A, (fun i ↦ (z i).val) ∈ V → z ∈ U j := by
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_univ x.val))
      obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp (hU j) x.val hj
      choose V hV hxV hVu using fun i ↦ (hu i).1 _ (hu i).2 (x.property i)
      exact ⟨j, univ.pi V, isOpen_set_pi finite_univ fun i _ ↦ hV i, fun i _ ↦ hxV i,
        fun z hz ↦ hs fun i _ ↦ hVu i (hz i trivial)⟩
    choose j V hV hxV hVU using hb
    obtain ⟨T, hT, hTV⟩ := TopologicalSpace.isOpen_iUnion_countable V hV
    obtain ⟨S, hS, h⟩ := hA n (⋃ x, V x)ᶜ (isOpen_iUnion hV).isClosed_compl fun y hy ↦ by
      by_contra! hn
      exact hy (mem_iUnion.mpr ⟨⟨fun i ↦ ⟨y i⟩, hn⟩, hxV ⟨fun i ↦ ⟨y i⟩, hn⟩⟩)
    have hL : IsLindelof (⋃ i, ⋃ c ∈ S i, {z : Fin (n + 1) → Pt A | z i = ⟨c⟩}) :=
      isLindelof_iUnion fun i ↦ (hS i).isLindelof_biUnion fun c _ ↦ hyp i ⟨c⟩
    obtain ⟨t, ht, hts⟩ := hL.elim_countable_subcover U hU ((subset_univ _).trans hcov)
    refine ⟨j '' T ∪ t, (hT.image _).union ht, fun z _ ↦ ?_⟩
    by_cases hz : (fun i ↦ (z i).val) ∈ ⋃ x, V x
    · rw [← hTV] at hz
      obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨j x, Or.inl ⟨x, hx, rfl⟩, hVU x z hzx⟩
    · obtain ⟨i, hi⟩ := h _ hz
      obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.mp
        (hts (mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨(z i).val, hi, show z i = ⟨(z i).val⟩ from rfl⟩⟩))
      exact mem_iUnion₂.mpr ⟨k, Or.inr hk, hzk⟩

private theorem not_countableSpread (hA : ¬ A.Countable) : ¬ CountableSpread (Pt A) := by
  intro h
  have hd : IsDiscrete (Pt.val ⁻¹' A : Set (Pt A)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨{x}, fun y hy hn ↦ ?_, ?_⟩
    · rw [mem_singleton_iff.mp hy] at hn
      exact (hn hx).elim
    · exact inter_eq_left.mpr (singleton_subset_iff.mpr hx)
  have hi := (h.out _ hd).image Pt.val
  refine hA (hi.mono fun r hr ↦ ?_)
  exact mem_image_of_mem Pt.val (show (⟨r⟩ : Pt A) ∈ Pt.val ⁻¹' A from hr)

end Space

/-- TBE-OP-11311 holds: some space has a `G_δ`-diagonal, uncountable spread, and a countable
ω-subcover for every open ω-cover. -/
theorem op11311 : FrontierMined.RankedTriple0230 := by
  obtain ⟨A, hA, hG⟩ := exists_good
  have hA : ¬A.Countable := fun h ↦
    (hA ▸ mk_le_aleph0_iff.mpr h.to_subtype).not_gt aleph0_lt_continuum
  exact ⟨Pt A, inferInstance, not_countableSpread hA, isGδ_diagonal,
    CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr (lindelof hG)⟩

end TopologyByExample.OpenProblems.Resolved.MixedLines
