/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.Resolved.GuessingUltrafilter
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.Topology.Compactification.StoneCech

/-!
# Totally initially `κ`-compact spaces for a singular cardinal `κ`

Let `κ = ℶ_ω`. There is a locally compact Hausdorff space which is totally initially `κ`-compact but
not `κ`-total, and some power of this space is not totally initially `κ`-compact.

The space is the complement of a point `p` in the space of ultrafilters on a discrete set `S` of
size `κ`. The set `S` is not total, because `p` does not converge in the space. If a filter with a
base of `κ` sets `G j` converged to `p`, then we could choose points `y j` in `G j` and members
`U j` of `p` which do not belong to `y j`. The ultrafilter `p` is such that there are members `V f`
of `p` for all functions `f` from `κ` to `2` with `V f ∩ V g ⊆ U j` up to a small set if `j` is the
least argument at which `f` and `g` differ. If `φ f` is such that `G (φ f)` is contained in the
neighbourhood of `p` given by `V f`, then a diagonal argument gives `f` and `g` with
`φ f = φ g = j`, and `y j` contradicts this.

This settles TBE-OP-4721 and TBE-OP-4635, which are questions of R. M. Stephenson.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TotallyInitially

open EncyclopediaAndHandbook GuessingUltrafilter

/-! ### The cardinal -/

private noncomputable abbrev kap : Cardinal.{0} := Cardinal.beth Ordinal.omega0

private abbrev Ix : Type := kap.ord.ToType

private theorem isStrongLimit_kap : Cardinal.IsStrongLimit kap :=
  Cardinal.isStrongLimit_beth.mpr Ordinal.isSuccLimit_omega0.isSuccPrelimit

private theorem aleph0_lt_kap : ℵ₀ < kap := by
  rw [← Cardinal.beth_zero]
  exact Cardinal.beth_lt_beth.mpr Ordinal.omega0_pos

private theorem cof_kap : (Cardinal.ord kap).cof < kap := by
  have h : (Cardinal.ord kap).cof = ℵ₀ :=
    (Ordinal.cof_map_of_isNormal (Cardinal.isNormal_ord.comp Cardinal.isNormal_beth)
      Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0
  rw [h]
  exact aleph0_lt_kap

private theorem mk_ix : #Ix = kap := by simp [Ix]

private theorem infinite_ix : Infinite Ix := by
  rw [Cardinal.infinite_iff, mk_ix]
  exact aleph0_lt_kap.le

private theorem noMaxOrder_ix : NoMaxOrder Ix :=
  Cardinal.noMaxOrder aleph0_lt_kap.le

private theorem mk_iio (d : Ix) : #(Iio d) < kap :=
  (Cardinal.mk_Iio_lt _ (by rw [mk_ix]; simp [Ix])).trans_eq mk_ix

private theorem mk_finset_le {T : Type} (h : #T ≤ kap) : #(Finset T) ≤ kap := by
  rcases finite_or_infinite T with h1 | h1
  · exact (Cardinal.mk_le_aleph0).trans aleph0_lt_kap.le
  · rwa [Cardinal.mk_finset_of_infinite]

private theorem mk_node : #(Node Ix) ≤ #Ix := by
  rw [Cardinal.mk_sigma]
  refine (Cardinal.sum_le_sum _ (fun _ => kap) fun d => mk_finset_le ?_).trans ?_
  · have h : #(Iio d → Bool) ≤ kap := by
      rw [← Cardinal.power_def, Cardinal.mk_bool]
      exact (isStrongLimit_kap.isStrongPrelimit (mk_iio d)).le
    rw [Cardinal.mk_prod, Cardinal.lift_id]
    exact (mul_le_mul' h h).trans (Cardinal.mul_eq_self aleph0_lt_kap.le).le
  · rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, mk_ix]
    exact (Cardinal.mul_eq_self aleph0_lt_kap.le).le

/-! ### The space -/

private theorem exists_point : ∃ p : Ultrafilter (Node Ix), (∀ j : Ix, {s | j < s.1} ∈ p) ∧
    ∀ U : Ix → Set (Node Ix), (∀ j, U j ∈ p) → ∃ V, (∀ f, V f ∈ p) ∧ Guess U V := by
  have := infinite_ix
  have := noMaxOrder_ix
  exact exists_ultrafilter mk_node

private noncomputable def pt : Ultrafilter (Node Ix) := exists_point.choose

private abbrev X : Type := {x : Ultrafilter (Node Ix) // x ≠ pt}

private theorem pure_ne (s : Node Ix) : (pure s : Ultrafilter (Node Ix)) ≠ pt := by
  intro h
  have h1 : {s' : Node Ix | s.1 < s'.1} ∈ (pure s : Ultrafilter (Node Ix)) :=
    h ▸ exists_point.choose_spec.1 s.1
  have h2 : s.1 < s.1 := Ultrafilter.mem_pure.mp h1
  exact lt_irrefl _ h2

/-- The isolated points of the space. -/
private noncomputable def iso (s : Node Ix) : X := ⟨pure s, pure_ne s⟩

/-- The deleted point gives an ultrafilter which does not converge. -/
private theorem not_converges (x : X) : ¬ ((pt.map iso : Ultrafilter X) : Filter X) ≤ 𝓝 x := by
  intro h
  have h1 : Tendsto (fun s => (pure s : Ultrafilter (Node Ix))) pt (𝓝 x.val) :=
    (continuous_subtypeVal.tendsto x).comp h
  exact x.property (tendsto_nhds_unique h1 (Ultrafilter.tendsto_pure_self pt))

private theorem not_total : ¬ IsKappaTotal kap X := by
  intro h
  obtain ⟨x, hx⟩ := h (range iso) (Cardinal.mk_range_le.trans (mk_node.trans mk_ix.le))
    (pt.map iso) (by
      rintro A rfl
      exact Ultrafilter.mem_map.mpr (univ_mem' fun s => mem_range_self s))
  exact not_converges x hx

/-- A filter generated by at most `κ` sets has a base indexed by `κ`. -/
private theorem exists_base {Y : Type} (ℱ : Set (Set Y)) (h : #ℱ ≤ kap) :
    ∃ G : Ix → Set Y, (∀ j, G j ∈ generate ℱ) ∧ ∀ P ∈ generate ℱ, ∃ j, G j ⊆ P := by
  have h1 : #(Finset ℱ) ≤ #Ix := (mk_finset_le h).trans mk_ix.ge
  obtain ⟨e⟩ := h1
  have hs := Function.invFun_surjective e.injective
  refine ⟨fun j => ⋂ A ∈ Function.invFun e j, (A : Set Y), fun j => ?_, fun P hP => ?_⟩
  · exact (biInter_finset_mem _).mpr fun A _ => mem_generate_of_mem A.property
  · obtain ⟨t, ht, htf, htP⟩ := mem_generate_iff.mp hP
    obtain ⟨j, hj⟩ := hs (htf.preimage Subtype.val_injective.injOn).toFinset
    refine ⟨j, fun y hy => htP fun A hA => ?_⟩
    exact mem_iInter₂.mp hy ⟨A, ht hA⟩ (by rw [hj]; simpa using hA)

private theorem totallyInitially : IsTotallyInitiallyKappaCompact kap X := by
  intro ℱ hℱ hne
  by_cases h : ∀ A ∈ pt, {x : X | A ∈ x.val} ∈ generate ℱ
  · exfalso
    obtain ⟨G, hG, hG'⟩ := exists_base ℱ hℱ
    have h1 (j : Ix) : (G j ∩ {x : X | {s | j < s.1} ∈ x.val}).Nonempty :=
      Filter.nonempty_of_mem (inter_mem (hG j) (h _ (exists_point.choose_spec.1 j)))
    choose y hy hy' using h1
    have h2 (j : Ix) : ∃ U ∈ pt, U ∉ (y j).val := by
      by_contra! h2
      exact (y j).property (Ultrafilter.coe_le_coe.mp fun A hA => h2 A hA)
    choose U hU hU' using h2
    obtain ⟨V, hV, hV'⟩ := exists_point.choose_spec.2 U hU
    choose φ hφ using fun f => hG' _ (h (V f) (hV f))
    obtain ⟨f, g, h3, h4⟩ := exists_diff φ
    refine hU' (φ f) (mem_of_superset (inter_mem (inter_mem (hφ f (hy _)) (hφ g ?_)) (hy' (φ f)))
      fun s hs => hV' f g _ h3 s hs.1 hs.2)
    exact h4 ▸ hy (φ f)
  · push Not at h
    obtain ⟨A, hA, hA'⟩ := h
    let C : Set X := {x | A ∈ x.val}ᶜ
    have h1 : generate (insert C ℱ) = generate ℱ ⊓ 𝓟 C := by
      rw [insert_eq, generate_union, generate_singleton, inf_comm]
    have hC : IsCompact C := by
      rw [Subtype.isCompact_iff]
      have h2 : Subtype.val '' C = {x : Ultrafilter (Node Ix) | A ∈ x}ᶜ := by
        ext x
        constructor
        · rintro ⟨x, hx, rfl⟩
          exact hx
        · intro hx
          exact ⟨⟨x, fun h => hx (h ▸ hA)⟩, hx, rfl⟩
      rw [h2]
      exact (ultrafilter_isOpen_basic A).isClosed_compl.isCompact
    refine ⟨insert C ℱ, ?_, ?_, le_generate_iff.mpr fun A hA =>
      mem_generate_of_mem (mem_insert_of_mem _ hA), fun W hW => ?_⟩
    · exact Cardinal.mk_insert_le.trans ((add_le_add hℱ
        (Cardinal.one_lt_aleph0.trans aleph0_lt_kap).le).trans_eq
          (Cardinal.add_eq_self aleph0_lt_kap.le))
    · rw [h1, inf_principal_neBot_iff]
      intro P hP
      by_contra h2
      rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty,
        disjoint_compl_right_iff_subset] at h2
      exact hA' (mem_of_superset hP h2)
    · obtain ⟨x, -, hx⟩ := hC.ultrafilter_le_nhds W (le_principal_iff.mpr
        (hW C (mem_insert _ _)))
      exact ⟨x, hx⟩

/-- There is a singular cardinal `κ` and a totally initially `κ`-compact regular `T₁` space which is
not `κ`-total. -/
theorem op4721 : ¬ TotallyInitiallyKappaCompactIsKappaTotalSingular := fun h =>
  not_total (h kap aleph0_lt_kap cof_kap X inferInstance inferInstance totallyInitially)

/-! ### Powers -/

/-- A family of `κ` sets of size at least `κ` has an injective choice function for `κ` many
members of each of them. -/
private theorem exists_injective {T K : Type} (hK : #K ≤ kap) (A : K → Set T)
    (hA : ∀ k, kap ≤ #(A k)) : ∃ t : K → T, Function.Injective t ∧ ∀ k, t k ∈ A k := by
  classical
  obtain ⟨e⟩ := hK.trans mk_ix.ge
  have h1 (d : Ix) (k : K) (r : (d' : Ix) → d' < d → T) :
      ∃ t ∈ A k, ∀ d' hd', r d' hd' ≠ t := by
    by_contra! h
    have h2 : A k ⊆ range fun d' : Iio d => r d'.val d'.property := fun t ht => by
      obtain ⟨d', hd', h3⟩ := h t ht
      exact ⟨⟨d', hd'⟩, h3⟩
    exact absurd ((hA k).trans ((Cardinal.mk_le_mk_of_subset h2).trans Cardinal.mk_range_le))
      (not_le.mpr (mk_iio d))
  rcases isEmpty_or_nonempty K with h0 | h0
  · exact ⟨fun k => h0.elim k, fun k => h0.elim k, fun k => h0.elim k⟩
  let F (d : Ix) (r : (d' : Ix) → d' < d → T) : T := (h1 d (Function.invFun e d) r).choose
  let u : Ix → T := (wellFounded_lt (α := Ix)).fix F
  have hu (d : Ix) : u d = F d fun d' _ => u d' := (wellFounded_lt (α := Ix)).fix_eq F d
  have h2 (d : Ix) := (h1 d (Function.invFun e d) fun d' _ => u d').choose_spec
  have h3 (d : Ix) : u d ∈ A (Function.invFun e d) := hu d ▸ (h2 d).1
  have h4 (d d' : Ix) (h : d' < d) : u d' ≠ u d := by
    rw [hu d]
    exact (h2 d).2 d' h
  refine ⟨fun k => u (e k), fun k k' h => ?_, fun k => ?_⟩
  · rcases lt_trichotomy (e k) (e k') with h5 | h5 | h5
    · exact (h4 _ _ h5 h).elim
    · exact e.injective h5
    · exact (h4 _ _ h5 h.symm).elim
  · simpa [Function.leftInverse_invFun e.injective k] using h3 (e k)

private theorem not_totallyInitially_pow :
    ¬ IsTotallyInitiallyKappaCompact kap ((Finset Ix → Node Ix) → X) := by
  classical
  have := infinite_ix
  intro h
  let y (t : Finset Ix) : (Finset Ix → Node Ix) → X := fun x => iso (x t)
  let Y (a : Ix) : Set ((Finset Ix → Node Ix) → X) := y '' {t | a ∈ t}
  have h1 : (generate (range Y)).NeBot := by
    have h2 : (map y atTop).NeBot := inferInstance
    refine h2.mono (le_generate_iff.mpr ?_)
    rintro _ ⟨a, rfl⟩
    refine mem_map.mpr (mem_of_superset (eventually_ge_atTop {a}) fun t ht => ?_)
    exact mem_image_of_mem y (Finset.singleton_subset_iff.mp ht)
  obtain ⟨𝒢, h2, h3, h4, h5⟩ := h (range Y) (Cardinal.mk_range_le.trans mk_ix.le) h1
  obtain ⟨G, hG, hG'⟩ := exists_base 𝒢 h2
  let T (j : Ix) : Set (Finset Ix) := {t | y t ∈ G j}
  have hT (j : Ix) : kap ≤ #(T j) := by
    by_contra! hj
    have h6 : (univ : Set Ix) ⊆ ⋃ t : T j, (t.val : Set Ix) := by
      intro a _
      obtain ⟨_, hz, t, hat, rfl⟩ := Filter.nonempty_of_mem (inter_mem (hG j)
        (h4 (mem_generate_of_mem (mem_range_self a))))
      exact mem_iUnion.mpr ⟨⟨t, hz⟩, hat⟩
    have h7 : kap ≤ #(T j) * ℵ₀ := by
      calc kap = #(univ : Set Ix) := by rw [Cardinal.mk_univ, mk_ix]
        _ ≤ #(⋃ t : T j, (t.val : Set Ix)) := Cardinal.mk_le_mk_of_subset h6
        _ ≤ Cardinal.sum fun t : T j => #(t.val : Set Ix) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum fun _ : T j => ℵ₀ := Cardinal.sum_le_sum _ _ fun t =>
          t.val.finite_toSet.lt_aleph0.le
        _ = #(T j) * ℵ₀ := by simp
    exact absurd h7 (not_le.mpr (Cardinal.mul_lt_of_lt aleph0_lt_kap.le hj aleph0_lt_kap))
  obtain ⟨t, ht, ht'⟩ := exists_injective (K := Ix × Node Ix) (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_ix]
    exact (mul_le_mul_right (mk_node.trans mk_ix.le) _).trans
      (Cardinal.mul_eq_self aleph0_lt_kap.le).le) (fun k => T k.1) fun k => hT k.1
  have : Nonempty (Ix × Node Ix) := ⟨(Classical.arbitrary Ix, ⟨Classical.arbitrary Ix, ∅⟩)⟩
  let x : Finset Ix → Node Ix := fun s => (Function.invFun t s).2
  have hx (j : Ix) (s : Node Ix) : ∃ r ∈ T j, x r = s :=
    ⟨t (j, s), ht' (j, s), by simp only [x, Function.leftInverse_invFun ht (j, s)]⟩
  have h6 : (generate 𝒢 ⊓ comap (fun z => z x) (map iso pt)).NeBot := by
    rw [inf_neBot_iff]
    rintro P hP Q ⟨R, hR, hRQ⟩
    obtain ⟨j, hj⟩ := hG' P hP
    obtain ⟨s, hs⟩ := Ultrafilter.nonempty_of_mem (f := pt) hR
    obtain ⟨r, hr, hr'⟩ := hx j s
    refine ⟨y r, hj hr, hRQ ?_⟩
    change iso (x r) ∈ R
    rwa [hr']
  obtain ⟨W, hW⟩ := Ultrafilter.exists_le (generate 𝒢 ⊓ comap (fun z => z x) (map iso pt))
  obtain ⟨z, hz⟩ := h5 W fun A hA => hW (mem_inf_of_left (mem_generate_of_mem hA))
  refine not_converges (z x) ?_
  have h7 : W.map (fun z => z x) = pt.map iso := by
    refine Ultrafilter.coe_le_coe.mp ?_
    exact map_le_iff_le_comap.mpr (hW.trans inf_le_right)
  rw [← h7]
  exact ((continuous_apply x).tendsto z).comp hz

/-- There is a singular cardinal `κ` and a totally initially `κ`-compact regular `T₁` space with a
power which is not totally initially `κ`-compact. -/
theorem op4635 : ¬ TotallyInitiallyKappaCompactProductiveSingular := fun h =>
  not_totallyInitially_pow (h kap aleph0_lt_kap cof_kap _ (fun _ => X)
    fun _ => ⟨inferInstance, inferInstance, totallyInitially⟩)

end TopologyByExample.OpenProblems.Resolved.TotallyInitially
