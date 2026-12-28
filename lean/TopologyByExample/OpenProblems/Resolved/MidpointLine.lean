/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.QuasiComponents
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Algebra.Order.LiminfLimsup
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Connected sets in spaces with the weak unique midset property

Let `S` be a connected subset of a metric space with the weak unique midset property. For two
points `a`, `b` of `S` there is a point of `S` equidistant from `a` and `b`. Hence `dist z` is
injective on `S` for every point `z` outside of `S`. If `S` is the whole space, then a continuous
injection to the line is given by the distance to a midpoint `o`, with a sign which depends on the
side of `o` (`exists_continuous_injOn`).

Let `f` be a continuous function which is injective on the connected set `S`. If the space is
rim-finite, then `f` is an embedding on `S` (`exists_sharp`). A point of `S` whose value under `f`
is neither the least nor the greatest value on `S` is an interior point of `S`
(`mem_nhds_of_between`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RimCompactLine

section General

variable {X : Type*} [TopologicalSpace X] {S : Set X} {f : X → ℝ}

/-- An initial part of a connected set, with respect to a continuous injection to the line, is
connected. -/
theorem isPreconnected_inter_Iic (hS : IsPreconnected S) (hf : Continuous f) (hi : InjOn f S)
    (t : ℝ) : IsPreconnected (S ∩ f ⁻¹' Iic t) := by
  have hle : IsClosed (f ⁻¹' Iic t) := isClosed_Iic.preimage hf
  have hge : IsClosed (f ⁻¹' Ici t) := isClosed_Ici.preimage hf
  by_cases hc : ∃ c ∈ S, f c = t
  · obtain ⟨c, hcS, hct⟩ := hc
    have key (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : S ∩ f ⁻¹' Iic t ⊆ A ∪ B)
        (hcA : c ∈ A) (hne : (S ∩ f ⁻¹' Iic t ∩ B).Nonempty) :
        (S ∩ f ⁻¹' Iic t ∩ (A ∩ B)).Nonempty := by
      obtain ⟨b, ⟨hbS, hbt⟩, hbB⟩ := hne
      obtain ⟨w, hwS, hw1, hw2, hw3⟩ := isPreconnected_closed_iff.1 hS
        (A ∩ f ⁻¹' Iic t ∪ f ⁻¹' Ici t) (B ∩ f ⁻¹' Iic t) ((hA.inter hle).union hge) (hB.inter hle)
        (fun w hw ↦ by
          rcases le_total (f w) t with h | h
          · rcases hAB ⟨hw, h⟩ with h1 | h1
            · exact Or.inl (Or.inl ⟨h1, h⟩)
            · exact Or.inr ⟨h1, h⟩
          · exact Or.inl (Or.inr h)) ⟨c, hcS, Or.inr hct.ge⟩ ⟨b, hbS, hbB, hbt⟩
      rcases hw1 with hw1 | hw1
      · exact ⟨w, ⟨hwS, hw3⟩, hw1.1, hw2⟩
      · have h1 : w = c := hi hwS hcS ((le_antisymm hw3 hw1).trans hct.symm)
        exact ⟨w, ⟨hwS, hw3⟩, h1 ▸ hcA, hw2⟩
    refine isPreconnected_closed_iff.2 fun A B hA hB hAB h1 h2 ↦ ?_
    rcases hAB ⟨hcS, hct.le⟩ with h | h
    · exact key A B hA hB hAB h h2
    · rw [inter_comm A]
      exact key B A hB hA (by rwa [union_comm]) h h1
  · push Not at hc
    rcases (S ∩ f ⁻¹' Iic t).eq_empty_or_nonempty with h1 | h1
    · rw [h1]
      exact isPreconnected_empty
    rcases (S ∩ f ⁻¹' Ici t).eq_empty_or_nonempty with h2 | h2
    · have h3 : S ∩ f ⁻¹' Iic t = S := inter_eq_left.2 fun w hw ↦ by
        by_contra h4
        exact notMem_empty w (h2 ▸ ⟨hw, (not_le.1 h4).le⟩)
      rwa [h3]
    · obtain ⟨w, hw, h3, h4⟩ := isPreconnected_closed_iff.1 hS _ _ hle hge
        (fun w _ ↦ le_total (f w) t) h1 h2
      exact absurd (le_antisymm h3 h4) (hc w hw)

theorem isPreconnected_inter_Ici (hS : IsPreconnected S) (hf : Continuous f) (hi : InjOn f S)
    (t : ℝ) : IsPreconnected (S ∩ f ⁻¹' Ici t) := by
  have h1 := isPreconnected_inter_Iic (f := fun x ↦ -f x) hS hf.neg
    (fun x hx y hy h ↦ hi hx hy (neg_injective h)) (-t)
  have h2 : (fun x ↦ -f x) ⁻¹' Iic (-t) = f ⁻¹' Ici t := by
    ext x
    simp
  rwa [h2] at h1

theorem isPreconnected_inter_Icc (hS : IsPreconnected S) (hf : Continuous f) (hi : InjOn f S)
    (s t : ℝ) : IsPreconnected (S ∩ f ⁻¹' Icc s t) := by
  have h1 := isPreconnected_inter_Iic (isPreconnected_inter_Ici hS hf hi s) hf
    (hi.mono inter_subset_left) t
  have h2 : S ∩ f ⁻¹' Icc s t = S ∩ f ⁻¹' Ici s ∩ f ⁻¹' Iic t := by
    rw [inter_assoc]
    rfl
  rwa [h2]

/-- In a rim-finite space a continuous injection of a connected set to the line is an embedding. -/
theorem exists_sharp (hr : RimFinite X) (hS : IsPreconnected S) (hf : Continuous f)
    (hi : InjOn f S) {c : X} (hc : c ∈ S) {W : Set X} (hW : W ∈ 𝓝 c) :
    ∃ η > 0, ∀ w ∈ S, |f w - f c| < η → w ∈ W := by
  obtain ⟨W', hW', hWo, hcW⟩ := mem_nhds_iff.1 hW
  obtain ⟨V, hV, hcV, hVW, hfin⟩ := hr c W' hWo hcW
  have h1 : ∃ η > 0, ∀ b ∈ frontier V ∩ S, η ≤ |f b - f c| := by
    have h2 : ((fun b ↦ |f b - f c|) '' (frontier V ∩ S)).Finite :=
      (hfin.subset inter_subset_left).image _
    have h3 : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ r ∈ (fun b ↦ |f b - f c|) '' (frontier V ∩ S), η ≤ r := by
      refine (eventually_all_finite h2).2 ?_
      rintro _ ⟨b, ⟨hb, hbS⟩, rfl⟩
      refine nhdsWithin_le_nhds (Iic_mem_nhds (abs_pos.2 (sub_ne_zero.2 fun h ↦ ?_)))
      rw [hi hbS hc h, hV.frontier_eq] at hb
      exact hb.2 hcV
    obtain ⟨η, h4, h5⟩ := (h3.and self_mem_nhdsWithin).exists
    exact ⟨η, h5, fun b hb ↦ h4 _ (mem_image_of_mem _ hb)⟩
  obtain ⟨η, hη, h2⟩ := h1
  refine ⟨η, hη, fun w hw hlt ↦ hW' (hVW ?_)⟩
  by_contra hwV
  have h3 : IsPreconnected (S ∩ f ⁻¹' uIcc (f c) (f w)) := isPreconnected_inter_Icc hS hf hi _ _
  obtain ⟨b, ⟨hbS, hb⟩, hbV⟩ : (S ∩ f ⁻¹' uIcc (f c) (f w) ∩ frontier V).Nonempty := by
    by_contra hcon
    have h4 (b : X) (hb : b ∈ S ∩ f ⁻¹' uIcc (f c) (f w)) (hbV : b ∉ V) : b ∉ closure V :=
      fun h5 ↦ hcon ⟨b, hb, by rw [hV.frontier_eq]; exact ⟨h5, hbV⟩⟩
    obtain ⟨b, -, h5, h6⟩ := h3 V (closure V)ᶜ hV isClosed_closure.isOpen_compl
      (fun b hb ↦ or_iff_not_imp_left.2 (h4 b hb)) ⟨c, ⟨hc, left_mem_uIcc⟩, hcV⟩
      ⟨w, ⟨hw, right_mem_uIcc⟩, h4 w ⟨hw, right_mem_uIcc⟩ hwV⟩
    exact h6 (subset_closure h5)
  exact absurd ((h2 b ⟨hbV, hbS⟩).trans (abs_sub_left_of_mem_uIcc hb)) (not_le.2 hlt)

/-- An injective continuous function on two connected sets with one common point cannot have a
strict minimum at that point. -/
theorem le_or_le_of_injOn {S₁ S₂ : Set X} {g : X → ℝ} (h₁ : IsPreconnected S₁)
    (h₂ : IsPreconnected S₂) (hg : Continuous g) (hi : InjOn g (S₁ ∪ S₂)) {a b c : X} (ha : a ∈ S₁)
    (hb : b ∈ S₂) (hc₁ : c ∈ S₁) (hc₂ : c ∈ S₂) (h : S₁ ∩ S₂ ⊆ {c}) : g a ≤ g c ∨ g b ≤ g c := by
  by_contra hcon
  push Not at hcon
  obtain ⟨w, hw, hw'⟩ := h₁.intermediate_value hc₁ ha hg.continuousOn
    ⟨(lt_min hcon.1 hcon.2).le, min_le_left _ _⟩
  obtain ⟨v, hv, hv'⟩ := h₂.intermediate_value hc₂ hb hg.continuousOn
    ⟨(lt_min hcon.1 hcon.2).le, min_le_right _ _⟩
  have h1 : w = v := hi (Or.inl hw) (Or.inr hv) (hw'.trans hv'.symm)
  have h2 : w = c := h ⟨hw, h1 ▸ hv⟩
  rw [h2] at hw'
  exact (lt_min hcon.1 hcon.2).ne hw'

/-- One side of a cut point in a connected space is connected, together with the cut point. -/
theorem Cut.isPreconnected [PreconnectedSpace X] {U : Set X} {p : X} (h : Cut U p) :
    IsPreconnected (insert p U) := by
  have key (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : insert p U ⊆ A ∪ B)
      (hpA : p ∈ A) (hne : (insert p U ∩ B).Nonempty) : (insert p U ∩ (A ∩ B)).Nonempty := by
    by_contra hcon
    have h1 : insert p U ∩ B = U ∩ Aᶜ := by
      ext w
      refine ⟨fun ⟨hw, hwB⟩ ↦ ?_, fun ⟨hw, hwA⟩ ↦ ?_⟩
      · have hwA : w ∉ A := fun hwA ↦ hcon ⟨w, hw, hwA, hwB⟩
        refine ⟨hw.resolve_left ?_, hwA⟩
        rintro rfl
        exact hwA hpA
      · exact ⟨mem_insert_of_mem _ hw, (hAB (mem_insert_of_mem _ hw)).resolve_left hwA⟩
    have h2 : IsClopen (insert p U ∩ B) :=
      ⟨h.isClosed.inter hB, h1 ▸ h.isOpen.inter hA.isOpen_compl⟩
    have h3 : p ∈ insert p U ∩ B := h2.eq_univ hne ▸ mem_univ p
    exact hcon ⟨p, h3.1, hpA, h3.2⟩
  refine isPreconnected_closed_iff.2 fun A B hA hB hAB h1 h2 ↦ ?_
  rcases hAB (mem_insert _ _) with h | h
  · exact key A B hA hB hAB h h2
  · rw [inter_comm A]
    exact key B A hB hA (by rwa [union_comm]) h h1

end General

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- A connected set contains a point equidistant from two given points of it. -/
theorem exists_midpoint (hS : IsPreconnected S) {a b : X} (ha : a ∈ S) (hb : b ∈ S) :
    ∃ m ∈ S, dist m a = dist m b := by
  obtain ⟨m, hm, h⟩ := hS.intermediate_value (f := fun w ↦ dist w a - dist w b) ha hb
    (by fun_prop) (show (0 : ℝ) ∈ _ by simp)
  exact ⟨m, hm, sub_eq_zero.1 h⟩

/-- The distance to a point outside of a connected set is injective on the set. -/
theorem injOn_dist (hw : Wump X) (hS : IsPreconnected S) {z : X} (hz : z ∉ S) :
    InjOn (dist z) S := by
  intro a ha b hb h
  by_contra hab
  obtain ⟨m, hm, h1⟩ := exists_midpoint hS ha hb
  exact hz (hw a b m z hab h1 h ▸ hm)

theorem isClosed_dist_le_or (a b c : X) :
    IsClosed {z : X | dist z a ≤ dist z c ∨ dist z b ≤ dist z c} := by
  have h (a : X) : IsClosed {z : X | dist z a ≤ dist z c} :=
    isClosed_le (by fun_prop) (by fun_prop)
  exact (h a).union (h b)

/-- A point of a connected set with values of the set on both sides is an interior point. -/
theorem mem_nhds_of_between (hw : Wump X) (hS : IsPreconnected S) {f : X → ℝ} (hf : Continuous f)
    (hi : InjOn f S) {a b c : X} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hac : f a < f c)
    (hcb : f c < f b) : S ∈ 𝓝 c := by
  by_contra hcon
  have h1 : c ∈ closure Sᶜ := by
    rw [closure_compl]
    exact fun h ↦ hcon (mem_interior_iff_mem_nhds.1 h)
  have h2 := isClosed_dist_le_or a b c
  have h3 : c ∈ {z : X | dist z a ≤ dist z c ∨ dist z b ≤ dist z c} := by
    refine closure_minimal (fun z hz ↦ ?_) h2 h1
    refine le_or_le_of_injOn (isPreconnected_inter_Iic hS hf hi (f c))
      (isPreconnected_inter_Ici hS hf hi (f c)) (by fun_prop)
      ((injOn_dist hw hS hz).mono (union_subset inter_subset_left inter_subset_left))
      ⟨ha, hac.le⟩ ⟨hb, hcb.le⟩ ⟨hc, le_rfl⟩ ⟨hc, le_rfl⟩ ?_
    rintro w ⟨⟨hwS, h3⟩, -, h4⟩
    exact hi hwS hc (le_antisymm h3 h4)
  simp only [mem_ofPred_eq, dist_self, dist_le_zero] at h3
  rcases h3 with rfl | rfl
  · exact lt_irrefl _ hac
  · exact lt_irrefl _ hcb

/-- On one side of a cut point `o` of a connected space the distance to `o` is injective. -/
theorem eq_of_dist_eq [PreconnectedSpace X] (hw : Wump X) {L : Set X} {o : X} (hL : Cut L o)
    (hne : L.Nonempty) {u v : X} (hu : u ∉ insert o L) (hv : v ∉ insert o L)
    (h : dist o u = dist o v) : u = v := by
  by_contra huv
  have hR := hL.compl
  have hcut {u v : X} (huv : u ≠ v) (h : dist o u = dist o v) :
      Cut ((insert o L)ᶜ ∩ {w | dist w u < dist w v}) o := by
    refine ⟨hR.isOpen.inter (isOpen_lt (by fun_prop) (by fun_prop)), ?_, fun h1 ↦ hR.notMem h1.1⟩
    have h1 : insert o ((insert o L)ᶜ ∩ {w | dist w u < dist w v}) =
        insert o (insert o L)ᶜ ∩ {w | dist w u ≤ dist w v} := by
      ext w
      constructor
      · rintro (rfl | ⟨h1, h2⟩)
        · exact ⟨mem_insert _ _, h.le⟩
        · exact ⟨mem_insert_of_mem _ h1, (show dist w u < dist w v from h2).le⟩
      · rintro ⟨h1, h2⟩
        rcases (show dist w u ≤ dist w v from h2).lt_or_eq with h3 | h3
        · rcases h1 with h1 | h1
          · exact Or.inl h1
          · exact Or.inr ⟨h1, h3⟩
        · exact Or.inl (hw u v w o huv h3 h)
    rw [h1]
    exact hR.isClosed.inter (isClosed_le (by fun_prop) (by fun_prop))
  have h1 := hcut huv h
  have h2 := hcut (Ne.symm huv) h.symm
  have hne' {u v : X} (huv : u ≠ v) : dist u u < dist u v := by simpa using huv
  have h3 : ∀ z ∈ L, dist z u ≤ dist z o ∨ dist z v ≤ dist z o := by
    intro z hz
    have hzR : z ∉ insert o (insert o L)ᶜ := by
      rintro (rfl | h3)
      · exact hL.notMem hz
      · exact h3 (mem_insert_of_mem _ hz)
    refine le_or_le_of_injOn h1.isPreconnected h2.isPreconnected (by fun_prop)
      ((injOn_dist hw hR.isPreconnected hzR).mono (union_subset
        (insert_subset_insert inter_subset_left) (insert_subset_insert inter_subset_left)))
      (mem_insert_of_mem _ ⟨hu, hne' huv⟩) (mem_insert_of_mem _ ⟨hv, hne' (Ne.symm huv)⟩)
      (mem_insert _ _) (mem_insert _ _) ?_
    rintro w ⟨h4 | ⟨-, h4⟩, h5 | ⟨-, h5⟩⟩
    · exact h4
    · exact h4
    · exact h5
    · exact absurd h4 (not_lt.2 (show dist w v < dist w u from h5).le)
  have h4 : o ∈ closure L := by
    by_contra h4
    have h5 : IsClosed L := by
      refine isClosed_of_closure_subset fun w hw ↦ ?_
      refine (closure_minimal (subset_insert _ _) hL.isClosed hw).resolve_left ?_
      rintro rfl
      exact h4 hw
    exact hL.notMem (IsClopen.eq_univ ⟨h5, hL.isOpen⟩ hne ▸ mem_univ o)
  have h5 := isClosed_dist_le_or u v o
  have h6 := closure_minimal (fun z hz ↦ h3 z hz) h5 h4
  simp only [mem_ofPred_eq, dist_self, dist_le_zero] at h6
  rcases h6 with rfl | rfl
  · exact hu (mem_insert _ _)
  · exact hv (mem_insert _ _)

/-- A connected metric space with the weak unique midset property has a continuous injection to the
line. -/
theorem exists_continuous_injective [PreconnectedSpace X] (hw : Wump X) :
    ∃ f : X → ℝ, Continuous f ∧ Function.Injective f := by
  rcases subsingleton_or_nontrivial X with hX | ⟨x, y, hxy⟩
  · exact ⟨fun _ ↦ 0, continuous_const, fun a b _ ↦ Subsingleton.elim a b⟩
  obtain ⟨o, -, ho⟩ := exists_midpoint isPreconnected_univ (mem_univ x) (mem_univ y)
  have hside {x y : X} (hxy : x ≠ y) (ho : dist o x = dist o y) :
      Cut {w | dist w x < dist w y} o ∧
        insert o {w | dist w x < dist w y} = {w | dist w x ≤ dist w y} := by
    have h1 : insert o {w | dist w x < dist w y} = {w | dist w x ≤ dist w y} := by
      ext w
      constructor
      · rintro (rfl | h1)
        · exact ho.le
        · exact (show dist w x < dist w y from h1).le
      · intro h1
        rcases (show dist w x ≤ dist w y from h1).lt_or_eq with h2 | h2
        · exact Or.inr h2
        · exact Or.inl (hw x y w o hxy h2 ho)
    refine ⟨⟨isOpen_lt (by fun_prop) (by fun_prop), ?_, fun h2 ↦ (ne_of_lt h2) ho⟩, h1⟩
    rw [h1]
    exact isClosed_le (by fun_prop) (by fun_prop)
  obtain ⟨hL, hL'⟩ := hside hxy ho
  obtain ⟨hR, hR'⟩ := hside (Ne.symm hxy) ho.symm
  have hLne : {w : X | dist w x < dist w y}.Nonempty := ⟨x, by simpa using hxy⟩
  have hRne : {w : X | dist w y < dist w x}.Nonempty := ⟨y, by simpa using Ne.symm hxy⟩
  refine ⟨fun w ↦ if dist w x ≤ dist w y then -dist o w else dist o w, ?_, fun a b hab ↦ ?_⟩
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) fun w h ↦ ?_
    rw [hw x y w o hxy h ho, dist_self, neg_zero]
  · have hzero {a b : X} (h : -dist o a = dist o b) : a = b := by
      have h1 := dist_nonneg (x := o) (y := a)
      have h2 := dist_nonneg (x := o) (y := b)
      exact (dist_eq_zero.1 (show dist o a = 0 by linarith)).symm.trans
        (dist_eq_zero.1 (show dist o b = 0 by linarith))
    simp only at hab
    split_ifs at hab with h1 h2 h2
    · by_cases ha : a = o
      · rw [ha, dist_self, neg_zero, eq_comm, neg_eq_zero, dist_eq_zero] at hab
        exact ha.trans hab
      by_cases hb : b = o
      · rw [hb, dist_self, neg_zero, neg_eq_zero, dist_eq_zero] at hab
        exact hab.symm.trans hb.symm
      have h3 {a : X} (ha : a ≠ o) (h1 : dist a x ≤ dist a y) :
          a ∉ insert o {w | dist w y < dist w x} := by
        rintro (h3 | h3)
        · exact ha h3
        · exact absurd h1 (not_le.2 h3)
      exact eq_of_dist_eq hw hR hRne (h3 ha h1) (h3 hb h2) (neg_injective hab)
    · exact hzero hab
    · exact (hzero hab.symm).symm
    · refine eq_of_dist_eq hw hL hLne ?_ ?_ hab
      · rwa [hL']
      · rwa [hL']

/-- A connected set in a metric space with the weak unique midset property has a continuous
injection to the line, which extends continuously to the space. -/
theorem exists_continuous_injOn (hw : Wump X) (hS : IsPreconnected S) :
    ∃ f : X → ℝ, Continuous f ∧ InjOn f S := by
  by_cases h : S = univ
  · subst h
    have : PreconnectedSpace X := ⟨hS⟩
    obtain ⟨f, hf, hi⟩ := exists_continuous_injective hw
    exact ⟨f, hf, hi.injOn⟩
  · obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem S).1 h
    exact ⟨dist z, by fun_prop, injOn_dist hw hS hz⟩

end TopologyByExample.OpenProblems.Resolved.RimCompactLine
