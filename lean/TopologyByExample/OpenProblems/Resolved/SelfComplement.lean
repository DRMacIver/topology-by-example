/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Spaces.BranchLimits
import TopologyByExample.OpenProblems.Resolved.UltrafilterChoice

/-!
# A Hausdorff space of size `𝔠` which is a `T₁`-complement of itself

There is a Hausdorff topology `t` on a set of size `𝔠`, and a topology `t'` homeomorphic to it, such
that `t` and `t'` together generate the discrete topology, while the nonempty sets which are open
for both are exactly the cofinite sets. So the lower bound `𝔠⁺` for the size of such spaces, which
S. Watson asked about, fails in ZFC. D. Shakhmatov and M. Tkachenko (*A compact Hausdorff topology
that is a `T₁`-complement of itself*, Fund. Math. 175 (2002), 163–173) have a countably compact
Tychonoff space of size `𝔠` with this property; the space here is only Hausdorff.

The set is `ℝ × Bool`. In the topology `t` the points `(x, false)` are isolated, and the
neighbourhoods of `(d, true)` are given by a filter on `ℝ`; for `t'` the two halves are exchanged.
The filter of `d` consists of the sets which belong to a free ultrafilter `u d` and contain almost
all elements of the set `T d`, up to countably many, where the sets `T d` form a partition of `ℝ`.
The ultrafilters are different from each other, and every countable infinite set belongs to `u d`
for uncountably many `d` in each of the sets `T e`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.SelfComplement

private theorem exists_free (a : ℕ ↪ ℝ) :
    𝔠 ≤ #{u : Ultrafilter ℝ | range a ∈ u ∧ (u : Filter ℝ) ≤ cofinite} := by
  obtain ⟨u, hu, hne, -⟩ := UltrafilterChoice.exists_ultrafilters (ι := ℝ) (κ := fun _ ↦ Unit)
    mk_real.le (fun _ _ ↦ id) (fun _ _ ↦ Function.injective_id)
    fun _ k l h ↦ (h (Subsingleton.elim k l)).elim
  rw [← mk_real]
  refine mk_le_of_injective (f := fun i ↦ ⟨(u i).map a, ?_, ?_⟩) fun i j h ↦ ?_
  · exact Ultrafilter.mem_map.2 (mem_of_superset univ_mem fun n _ ↦ mem_range_self (f := a) n)
  · exact (Filter.map_mono (hu i)).trans a.injective.tendsto_cofinite
  · have h1 := congrArg (fun v ↦ ((v : Ultrafilter ℝ) : Filter ℝ)) (congrArg Subtype.val h)
    have h2 : (u i : Filter ℕ) = u j := Filter.map_injective a.injective (by simpa using h1)
    exact hne i j () () (by rw [Ultrafilter.coe_injective h2])

private theorem exists_data : ∃ (u : ℝ → Ultrafilter ℝ) (e : ℝ → ℝ), Function.Injective u ∧
    (∀ d, (u d : Filter ℝ) ≤ cofinite) ∧ (∀ d, ∃ A ∈ u d, A.Countable) ∧
    ∀ a : ℕ ↪ ℝ, ∀ x, ¬ {d | range a ∈ u d ∧ e d = x}.Countable := by
  have h1 : #(ℕ ↪ ℝ) ≤ 𝔠 := (mk_le_of_injective DFunLike.coe_injective).trans
    (by simp [mk_real])
  have h2 : #((ℕ ↪ ℝ) × ℝ × ℝ) = #ℝ := by
    refine le_antisymm ?_ (mk_le_of_injective (f := fun x ↦ (⟨fun n ↦ (n : ℝ), Nat.cast_injective⟩,
      x, x)) fun x y h ↦ (Prod.ext_iff.1 (Prod.ext_iff.1 h).2).1)
    simp only [mk_prod, lift_id, mk_real]
    exact (mul_le_mul_left h1 _).trans (by simp)
  obtain ⟨φ⟩ := Cardinal.eq.1 h2.symm
  obtain ⟨u, hu, hA⟩ := exists_injective_mem_of_continuum mk_real.le _ fun d ↦ exists_free (φ d).1
  refine ⟨u, fun d ↦ (φ d).2.1, hu, fun d ↦ (hA d).2, fun d ↦ ⟨_, (hA d).1, countable_range _⟩,
    fun a x hc ↦ ?_⟩
  have h : range (fun y : ℝ ↦ φ.symm (a, x, y)) ⊆ {d | range a ∈ u d ∧ (φ d).2.1 = x} := by
    rintro _ ⟨y, rfl⟩
    have := (hA (φ.symm (a, x, y))).1
    simp only [Equiv.apply_symm_apply] at this
    exact ⟨this, by simp⟩
  have := (hc.mono h).to_subtype
  have hinj : Function.Injective (rangeFactorization fun y : ℝ ↦ φ.symm (a, x, y)) :=
    rangeFactorization_injective.2 fun y z hyz ↦ ?_
  · exact not_countable (α := ℝ) hinj.countable
  exact (Prod.ext_iff.1 (Prod.ext_iff.1 (φ.symm.injective hyz)).2).2

/-- The filter of the sets with countable complement. -/
private def cc : Filter ℝ where
  sets := {s | sᶜ.Countable}
  univ_sets := by simp
  sets_of_superset h h' := Countable.mono (compl_subset_compl.2 h') h
  inter_sets h h' := by
    simp only [mem_ofPred_eq, compl_inter] at h h' ⊢
    exact h.union h'

private theorem mem_cc {s : Set ℝ} : s ∈ cc ↔ sᶜ.Countable := Iff.rfl

variable {ℱ : ℝ → Filter ℝ}

/-- The points `(x, false)` are isolated, and the filter `ℱ d` converges to `(d, true)`. -/
@[instance_reducible]
private def top (ℱ : ℝ → Filter ℝ) : TopologicalSpace (ℝ × Bool) where
  IsOpen U := ∀ d, (d, true) ∈ U → {x | (x, false) ∈ U} ∈ ℱ d
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hU hV d h := inter_mem (hU d h.1) (hV d h.2)
  isOpen_sUnion _ hS d := fun ⟨U, hU, h⟩ ↦
    mem_of_superset (hS U hU d h) fun _ hx ↦ ⟨U, hU, hx⟩

private def flip : ℝ × Bool ≃ ℝ × Bool :=
  ⟨fun p ↦ (p.1, !p.2), fun p ↦ (p.1, !p.2), fun p ↦ by simp, fun p ↦ by simp⟩

private theorem t2 (hc : ∀ d, ℱ d ≤ cofinite)
    (hd : ∀ d d', d ≠ d' → Disjoint (ℱ d) (ℱ d')) : @T2Space _ (top ℱ) := by
  let _ := top ℱ
  have h1 (x : ℝ) : IsOpen ({(x, false)} : Set (ℝ × Bool)) := fun d h ↦ by simp at h
  have h2 {d : ℝ} {V : Set ℝ} (hV : V ∈ ℱ d) :
      IsOpen ({(d, true)} ∪ (fun x ↦ (x, false)) '' V : Set (ℝ × Bool)) := fun d' h ↦ by
    obtain rfl : d' = d := by simpa using h
    exact mem_of_superset hV fun x hx ↦ Or.inr ⟨x, hx, rfl⟩
  have h3 (x d : ℝ) : ∃ U V : Set (ℝ × Bool), IsOpen U ∧ IsOpen V ∧ (x, false) ∈ U ∧
      (d, true) ∈ V ∧ Disjoint U V := by
    refine ⟨_, _, h1 x, h2 (hc d (finite_singleton x).compl_mem_cofinite), rfl, Or.inl rfl, ?_⟩
    simp
  refine ⟨?_⟩
  rintro ⟨x, _ | _⟩ ⟨y, _ | _⟩ h
  · exact ⟨_, _, h1 x, h1 y, rfl, rfl, by simpa [eq_comm] using h⟩
  · exact h3 x y
  · obtain ⟨U, V, hU, hV, h4, h5, h6⟩ := h3 y x
    exact ⟨V, U, hV, hU, h5, h4, h6.symm⟩
  · have hxy : x ≠ y := fun h' ↦ h (by rw [h'])
    obtain ⟨V, hV, W, hW, hVW⟩ := Filter.disjoint_iff.1 (hd x y hxy)
    refine ⟨_, _, h2 hV, h2 hW, Or.inl rfl, Or.inl rfl, ?_⟩
    rw [Set.disjoint_left] at hVW ⊢
    rintro _ (rfl | ⟨a, ha, rfl⟩) (h' | ⟨b, hb, h'⟩)
    · exact h h'
    · simp at h'
    · simp at h'
    · obtain rfl : b = a := by simpa using h'
      exact hVW ha hb

/-- TBE-OP-3693: there is a Hausdorff space of size `𝔠` which is a `T₁`-complement of itself. -/
public theorem op3693 : ¬ Opit1SetTheoretic.WatsonSelfT1ComplementHausdorffCardAboveContinuum := by
  intro H
  obtain ⟨u, e, hu, hfree, hcount, hmany⟩ := exists_data
  let ℱ (d : ℝ) : Filter ℝ := (u d : Filter ℝ) ⊔ (cc ⊓ 𝓟 {x | e x = d})
  have hc (d) : ℱ d ≤ cofinite := sup_le (hfree d)
    (inf_le_left.trans fun s hs ↦ mem_cc.2 (Filter.mem_cofinite.1 hs).countable)
  have hd (d d') (h : d ≠ d') : Disjoint (ℱ d) (ℱ d') := by
    have h1 (d d') : Disjoint (u d : Filter ℝ) (cc ⊓ 𝓟 {x | e x = d'}) := by
      obtain ⟨A, hA, hAc⟩ := hcount d
      exact (disjoint_compl_right.filter_principal.mono (le_principal_iff.2 hA)
        (le_principal_iff.2 (mem_cc.2 (by simpa using hAc)))).mono_right inf_le_left
    refine disjoint_sup_left.2 ⟨disjoint_sup_right.2 ⟨?_, h1 d d'⟩,
      disjoint_sup_right.2 ⟨(h1 d' d).symm, ?_⟩⟩
    · exact Ultrafilter.disjoint_iff_not_le.2 fun h' ↦ h (hu (Ultrafilter.eq_of_le h'))
    · refine Disjoint.mono inf_le_right inf_le_right (disjoint_principal_principal.2 ?_)
      exact Set.disjoint_left.2 fun x hx hx' ↦ h (hx.symm.trans hx')
  let t := top ℱ
  let t' := t.induced flip
  have ht' (U : Set (ℝ × Bool)) :
      IsOpen[t'] U ↔ ∀ d, (d, false) ∈ U → {x | (x, true) ∈ U} ∈ ℱ d := by
    have h : IsOpen[t'] U ↔ IsOpen[t] (flip.symm ⁻¹' U) := by
      constructor
      · rintro ⟨V, hV, rfl⟩
        rwa [← preimage_comp, flip.self_comp_symm, preimage_id]
      · exact fun h ↦ ⟨_, h, by rw [← preimage_comp, flip.symm_comp_self, preimage_id]⟩
    rw [h]
    exact Iff.rfl
  have hT2 : @T2Space _ t := t2 hc hd
  have hiso : @Homeomorph _ _ t t' := @Homeomorph.symm _ _ t' t
    (@Equiv.toHomeomorphOfIsInducing _ _ t' t flip (@IsInducing.mk _ _ t' t _ rfl))
  have hT2' : @T2Space _ t' := @Homeomorph.t2Space _ _ t t' hT2 hiso
  refine (H (ℝ × Bool) t t' inferInstance hT2 (@T2Space.t1Space _ t' hT2') ⟨hiso⟩ ?_ ?_).not_gt ?_
  · refine @discreteTopology_iff_forall_isOpen _ (t ⊓ t') |>.2 fun S ↦ ?_
    have h1 (x : ℝ) : IsOpen[t] {(x, false)} := fun d h ↦ by simp at h
    have h2 (x : ℝ) : IsOpen[t'] {(x, true)} := (ht' _).2 fun d h ↦ by simp at h
    rw [← biUnion_of_singleton S]
    refine @isOpen_biUnion _ _ (t ⊓ t') _ _ fun p _ ↦ ?_
    obtain ⟨x, _ | _⟩ := p
    · exact (inf_le_left : t ⊓ t' ≤ t) _ (h1 x)
    · exact (inf_le_right : t ⊓ t' ≤ t') _ (h2 x)
  · refine fun U ↦ ⟨fun ⟨h1, h2⟩ ↦ or_iff_not_imp_right.2 fun hinf ↦ ?_, ?_⟩
    · rw [ht'] at h2
      have key {A : Set ℝ} (hA : A.Infinite) {b : Bool} (hAU : ∀ x ∈ A, (x, b) ∉ U)
          (h1 : ∀ d, (d, !b) ∈ U → {x | (x, b) ∈ U} ∈ ℱ d)
          (h2 : ∀ d, (d, b) ∈ U → {x | (x, !b) ∈ U} ∈ ℱ d) (x : ℝ) : (x, b) ∉ U := by
        intro hx
        have a := hA.natEmbedding
        let a' : ℕ ↪ ℝ := a.trans (Function.Embedding.subtype _)
        have h3 : ({y | (y, !b) ∈ U}ᶜ ∩ {y | e y = x}).Countable := by
          have h4 := mem_inf_principal.1 (mem_sup.1 (h2 x hx)).2
          refine Set.Countable.mono ?_ (mem_cc.1 h4)
          exact fun y hy h ↦ hy.1 (h hy.2)
        refine hmany a' x (Set.Countable.mono ?_ h3)
        refine fun d hd ↦ ⟨fun hdU ↦ ?_, hd.2⟩
        obtain ⟨y, hy, n, rfl⟩ := (u d).nonempty_of_mem (inter_mem (mem_sup.1 (h1 d hdU)).1 hd.1)
        exact hAU _ (a n).property hy
      have h3 (b : Bool) (h : {x | (x, b) ∉ U}.Infinite) : U = ∅ := by
        have h4 (b) (h : {x | (x, b) ∉ U}.Infinite)
            (h1 : ∀ d, (d, !b) ∈ U → {x | (x, b) ∈ U} ∈ ℱ d)
            (h2 : ∀ d, (d, b) ∈ U → {x | (x, !b) ∈ U} ∈ ℱ d) : U = ∅ := by
          have h5 := key h (fun _ h ↦ h) h1 h2
          refine eq_empty_of_forall_notMem fun ⟨x, b'⟩ hx ↦ ?_
          rcases Bool.eq_or_eq_not b' b with rfl | rfl
          · exact h5 x hx
          · obtain ⟨y, hy⟩ := (u x).nonempty_of_mem (mem_sup.1 (h1 x hx)).1
            exact h5 y hy
        cases b
        · exact h4 false h h1 h2
        · exact h4 true h h2 h1
      by_contra hne
      refine hinf (((not_infinite.1 fun h ↦ hne (h3 false h)).image fun x ↦ (x, false)).union
        ((not_infinite.1 fun h ↦ hne (h3 true h)).image fun x ↦ (x, true)) |>.subset ?_)
      rintro ⟨x, _ | _⟩ h
      · exact Or.inl ⟨x, h, rfl⟩
      · exact Or.inr ⟨x, h, rfl⟩
    · rintro (rfl | h)
      · exact ⟨@isOpen_empty _ t, @isOpen_empty _ t'⟩
      · have h1 (b : Bool) (d : ℝ) : {x | (x, b) ∈ U} ∈ ℱ d :=
          hc d (h.preimage (f := fun x : ℝ ↦ (x, b)) fun x _ y _ h ↦ (Prod.ext_iff.1 h).1)
        exact ⟨fun d _ ↦ h1 false d, (ht' _).2 fun d _ ↦ h1 true d⟩
  · simp [mk_real]

end TopologyByExample.OpenProblems.Resolved.SelfComplement
