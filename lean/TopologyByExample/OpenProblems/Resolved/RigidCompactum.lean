/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Separation.Connected
import TopologyByExample.OpenProblems.Resolved.CircleChains

/-!
# A compact metrizable space without partial embeddings

Let `K n` be continua such that `K n` does not embed into `K m` for `n ≠ m`. We construct a compact
metrizable space `X` which is a union of disjoint sets that are points or copies of the continua
`K n`, one for each `n`, such that every nonempty open set contains one of the copies. The space is
the set of all pairs `(c, y)` of a point `c` of the Cantor set and a sequence of points `y n` of
`K n`, where `y n` is a given function of `c` unless `c` is the `n`-th point of a countable dense
set. If a map is continuous and injective on a nonempty open subset of `X`, then it is the identity
there.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CircleChains

private abbrev Cantor : Type := ℕ → Bool

private abbrev Kn (n : ℕ) : Type := continuum n

private instance (n : ℕ) : CompactSpace (Kn n) :=
  isCompact_iff_compactSpace.1 (isCompact_continuum n)

private instance (n : ℕ) : ConnectedSpace (Kn n) :=
  isConnected_iff_connectedSpace.1 (isConnected_continuum n)

/-- A sequence with dense tails. -/
private theorem exists_dense_tails (n : ℕ) : ∃ d : ℕ → Kn n, ∀ O : Set (Kn n), IsOpen O →
    O.Nonempty → ∀ N, ∃ k ≥ N, d k ∈ O := by
  let e := TopologicalSpace.denseSeq (Kn n)
  refine ⟨fun k ↦ e k.unpair.1, fun O hO hne N ↦ ?_⟩
  obtain ⟨i, hi⟩ := (TopologicalSpace.denseRange_denseSeq (Kn n)).exists_mem_open hO hne
  exact ⟨Nat.pair i N, Nat.right_le_pair i N, by simpa using hi⟩

private noncomputable def dd (n : ℕ) : ℕ → Kn n := (exists_dense_tails n).choose

private theorem exists_dd {n : ℕ} {O : Set (Kn n)} (hO : IsOpen O) (hne : O.Nonempty) (N : ℕ) :
    ∃ k ≥ N, dd n k ∈ O := (exists_dense_tails n).choose_spec O hO hne N

private instance (x : Cantor) : (𝓝[≠] x).NeBot := by
  rw [← mem_closure_iff_nhdsWithin_neBot, mem_closure_iff_nhds]
  intro U hU
  obtain ⟨I, hI, t, ht, hsub⟩ := by simpa only [nhds_pi, Filter.mem_pi] using hU
  obtain ⟨k, hk⟩ := hI.exists_notMem
  refine ⟨update x k (!(x k)), hsub fun i hi ↦ ?_, fun h ↦ ?_⟩
  · rw [update_of_ne (fun h : i = k ↦ hk (h ▸ hi))]
    exact mem_of_mem_nhds (ht i)
  · have h1 := congrFun (show update x k (!(x k)) = x from h) k
    simp at h1

/-- An injective sequence that is dense in the Cantor set. -/
private theorem exists_dense_points : ∃ q : ℕ → Cantor, Injective q ∧ ∀ U : Set Cantor, IsOpen U →
    U.Nonempty → ∀ N, ∃ n ≥ N, q n ∈ U := by
  obtain ⟨D, hDc, hD⟩ := TopologicalSpace.exists_countable_dense Cantor
  have hinf : D.Infinite := fun h ↦ by
    have h1 := h.isClosed.closure_eq
    rw [hD.closure_eq] at h1
    exact infinite_univ (h1 ▸ h)
  have := hinf.to_subtype
  have := hDc.to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := D)
  refine ⟨fun n ↦ e n, Subtype.val_injective.comp e.injective, fun U hU hne N ↦ ?_⟩
  have h1 : (U ∩ D).Infinite := fun h ↦ by
    have h2 : IsOpen (U \ (U ∩ D)) := hU.sdiff h.isClosed
    have h3 : (U \ (U ∩ D)).Nonempty := by
      by_contra h4
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h4
      obtain ⟨x, hx⟩ := hne
      exact (infinite_of_mem_nhds x (hU.mem_nhds hx)) (h.subset h4)
    obtain ⟨x, hx, hx'⟩ := hD.inter_open_nonempty _ h2 h3
    exact hx.2 ⟨hx.1, hx'⟩
  by_contra! h
  refine h1 (((finite_lt_nat N).image fun n ↦ (e n : Cantor)).subset fun x hx ↦ ?_)
  refine ⟨e.symm ⟨x, hx.2⟩, ?_, by simp⟩
  by_contra h2
  exact h _ (not_lt.1 h2) (by simpa using hx.1)

private noncomputable def qq : ℕ → Cantor := exists_dense_points.choose

private theorem qq_injective : Injective qq := exists_dense_points.choose_spec.1

private theorem exists_qq {U : Set Cantor} (hU : IsOpen U) (hne : U.Nonempty) (N : ℕ) :
    ∃ n ≥ N, qq n ∈ U := exists_dense_points.choose_spec.2 U hU hne N

private noncomputable def rr (n : ℕ) (c : Cantor) : Kn n := dd n (PiNat.firstDiff c (qq n))

private theorem firstDiff_eventually {c q : Cantor} (h : c ≠ q) :
    ∀ᶠ c' in 𝓝 c, PiNat.firstDiff c' q = PiNat.firstDiff c q := by
  let N := PiNat.firstDiff c q
  have h1 : ∀ᶠ c' in 𝓝 c, ∀ i ≤ N, c' i = c i := by
    refine (finite_le_nat N).eventually_all.2 fun i _ ↦ ?_
    exact (continuous_apply i).continuousAt.eventually_mem (isOpen_discrete {c i} |>.mem_nhds rfl)
  filter_upwards [h1] with c' hc'
  have h2 : c' N ≠ q N := by
    rw [hc' N le_rfl]
    exact PiNat.apply_firstDiff_ne h
  have h3 : c' ≠ q := fun h ↦ h2 (by rw [h])
  refine le_antisymm (not_lt.1 fun h4 ↦ h2 (PiNat.apply_eq_of_lt_firstDiff h4)) ?_
  by_contra! h4
  have h5 := PiNat.apply_firstDiff_ne h3
  rw [hc' _ h4.le] at h5
  exact h5 (PiNat.apply_eq_of_lt_firstDiff h4)

private theorem rr_eventually {n : ℕ} {c : Cantor} (h : c ≠ qq n) :
    ∀ᶠ c' in 𝓝 c, rr n c' = rr n c :=
  (firstDiff_eventually h).mono fun _ h ↦ congrArg (dd n) h

/-- Near the `n`-th special point the function takes values in all open sets. -/
private theorem exists_rr {n : ℕ} {U : Set Cantor} (hU : U ∈ 𝓝 (qq n)) {O : Set (Kn n)}
    (hO : IsOpen O) (hne : O.Nonempty) : ∃ c ∈ U, c ≠ qq n ∧ rr n c ∈ O := by
  obtain ⟨I, hI, t, ht, hsub⟩ := by simpa only [nhds_pi, Filter.mem_pi] using hU
  obtain ⟨N, hN⟩ := hI.bddAbove
  obtain ⟨k, hk, hkO⟩ := exists_dd hO hne (N + 1)
  let c : Cantor := update (qq n) k (!(qq n k))
  have hck : c k ≠ qq n k := by simp [c]
  have hc : c ≠ qq n := fun h ↦ hck (by rw [h])
  have hci {i : ℕ} (hi : i ≠ k) : c i = qq n i := update_of_ne hi _ _
  have h1 : PiNat.firstDiff c (qq n) = k := by
    by_contra h
    exact PiNat.apply_firstDiff_ne hc (hci h)
  refine ⟨c, hsub fun i hi ↦ ?_, hc, ?_⟩
  · rw [hci (by have := hN hi; omega)]
    exact mem_of_mem_nhds (ht i)
  · rw [rr, h1]
    exact hkO

private def Rig : Set (Cantor × ∀ n, Kn n) := {p | ∀ n, p.1 ≠ qq n → p.2 n = rr n p.1}

private instance : TopologicalSpace.MetrizableSpace Rig :=
  haveI : TopologicalSpace.MetrizableSpace Cantor :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable _
  .subtype _

private theorem isClosed_rig : IsClosed Rig := by
  rw [Rig, ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  simp only [mem_compl_iff, mem_ofPred_eq, Classical.not_imp] at hp
  have h1 : ∀ᶠ p' : Cantor × ∀ n, Kn n in 𝓝 p, rr n p'.1 = rr n p.1 ∧ p'.1 ≠ qq n :=
    continuous_fst.continuousAt.eventually ((rr_eventually hp.1).and
      (isOpen_ne.mem_nhds hp.1))
  have h2 : ∀ᶠ p' : Cantor × ∀ n, Kn n in 𝓝 p, p'.2 n ≠ rr n p.1 :=
    ((continuous_apply n).comp continuous_snd).continuousAt.eventually_ne hp.2
  filter_upwards [h1, h2] with p' h1 h2 h3
  exact h2 ((h3 h1.2).trans h1.1)

/-- The copy of `K n`. -/
private noncomputable def copy (n : ℕ) (y : Kn n) : Rig :=
  ⟨(qq n, update (fun m ↦ rr m (qq n)) n y), fun m hm ↦ by
    have h : m ≠ n := fun h ↦ hm (congrArg qq h.symm)
    simp [h]⟩

private theorem copy_fst (n : ℕ) (y : Kn n) : (copy n y).val.1 = qq n := rfl

private theorem copy_snd (n : ℕ) (y : Kn n) :
    (copy n y).val.2 = update (fun m ↦ rr m (qq n)) n y := rfl

private theorem continuous_copy (n : ℕ) : Continuous (copy n) :=
  (continuous_const.prodMk (continuous_const.update n continuous_id)).subtype_mk _

private theorem copy_injective (n : ℕ) : Injective (copy n) := fun y y' h ↦ by
  have h1 := congrFun (congrArg (fun p : Rig ↦ p.val.2) h) n
  simpa [copy_snd] using h1

private theorem eq_copy {n : ℕ} {p : Rig} (h : p.val.1 = qq n) : p = copy n (p.val.2 n) := by
  refine Subtype.ext (Prod.ext h (funext fun m ↦ ?_))
  by_cases hm : m = n
  · subst hm
    simp [copy_snd]
  · have h1 : p.val.1 ≠ qq m := fun h2 ↦ hm (qq_injective (h2.symm.trans h))
    rw [p.property m h1, h]
    simp [copy_snd, hm]

private theorem exists_copy_subset {W : Set Rig} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ n, range (copy n) ⊆ W := by
  classical
  obtain ⟨p, hp⟩ := hne
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 (hW'.mem_nhds hp)
  obtain ⟨I, hI, t, ht, hsub⟩ := by simpa only [nhds_pi, Filter.mem_pi] using hV
  -- a point which is not special for the coordinates in `I`
  obtain ⟨c, hcU, hc⟩ : ∃ c ∈ interior U, ∀ n ∈ I, c ≠ qq n ∧ rr n c ∈ interior (t n) := by
    by_cases h : ∃ m ∈ I, p.val.1 = qq m
    · obtain ⟨m, hm, hpm⟩ := h
      have h1 : ∀ᶠ c in 𝓝 (qq m), c ∈ interior U ∧
          ∀ n ∈ I, n ≠ m → c ≠ qq n ∧ rr n c ∈ interior (t n) := by
        refine Filter.Eventually.and (hpm ▸ interior_mem_nhds.2 hU)
          (hI.eventually_all.2 fun n _ ↦ ?_)
        by_cases hnm : n = m
        · exact .of_forall fun _ h ↦ absurd hnm h
        · have h2 : qq m ≠ qq n := fun h ↦ hnm (qq_injective h.symm)
          filter_upwards [rr_eventually h2, isOpen_ne.mem_nhds h2] with c h3 h4 _
          refine ⟨h4, ?_⟩
          rw [h3, ← hpm, ← p.property n (by rwa [hpm])]
          exact mem_interior_iff_mem_nhds.2 (ht n)
      obtain ⟨c, hc, hcm, hcO⟩ := exists_rr h1 isOpen_interior
        ⟨_, mem_interior_iff_mem_nhds.2 (ht m)⟩
      refine ⟨c, hc.1, fun n hn ↦ ?_⟩
      by_cases hnm : n = m
      · subst hnm
        exact ⟨hcm, hcO⟩
      · exact hc.2 n hn hnm
    · push Not at h
      exact ⟨p.val.1, mem_interior_iff_mem_nhds.2 hU, fun n hn ↦ ⟨h n hn, by
        rw [← p.property n (h n hn)]
        exact mem_interior_iff_mem_nhds.2 (ht n)⟩⟩
  have h1 : ∀ᶠ c' in 𝓝 c, c' ∈ interior U ∧ ∀ n ∈ I, c' ≠ qq n ∧ rr n c' ∈ interior (t n) := by
    refine Filter.Eventually.and (isOpen_interior.mem_nhds hcU) (hI.eventually_all.2 fun n hn ↦ ?_)
    filter_upwards [rr_eventually (hc n hn).1, isOpen_ne.mem_nhds (hc n hn).1] with c' h2 h3
    exact ⟨h3, by rw [h2]; exact (hc n hn).2⟩
  obtain ⟨O, hO, hOo, hcO⟩ := mem_nhds_iff.1 h1
  obtain ⟨n, -, hn⟩ := exists_qq hOo ⟨c, hcO⟩ 0
  refine ⟨n, ?_⟩
  rintro _ ⟨y, rfl⟩
  have h2 := hO hn
  refine hUV ⟨interior_subset h2.1, hsub fun m hm ↦ ?_⟩
  have h3 : m ≠ n := fun h ↦ (h2.2 m hm).1 (by rw [h])
  rw [copy_snd, update_of_ne h3]
  exact interior_subset (h2.2 m hm).2

/-- Injective continuous images of the continua. -/
private theorem range_subset {n : ℕ} {f : Kn n → Rig} (hf : Continuous f) (hfi : Injective f) :
    range f ⊆ range (copy n) := by
  have h1 (y y' : Kn n) : (f y).val.1 = (f y').val.1 := by
    have h2 : (range fun y ↦ (f y).val.1).Subsingleton :=
      (isPreconnected_range (by fun_prop)).subsingleton
    exact h2 ⟨y, rfl⟩ ⟨y', rfl⟩
  obtain ⟨a, ha, b, hb, hab⟩ := nontrivial_continuum n
  have h2 : ∃ m, (f ⟨a, ha⟩).val.1 = qq m := by
    by_contra! h
    refine hab (congrArg Subtype.val (hfi (a₁ := ⟨a, ha⟩) (a₂ := ⟨b, hb⟩) ?_))
    refine Subtype.ext (Prod.ext (h1 _ _) (funext fun m ↦ ?_))
    rw [(f ⟨a, ha⟩).property m (h m), (f ⟨b, hb⟩).property m (h1 ⟨a, ha⟩ ⟨b, hb⟩ ▸ h m),
      h1 ⟨a, ha⟩ ⟨b, hb⟩]
  obtain ⟨m, hm⟩ := h2
  have h3 (y : Kn n) : f y = copy m ((f y).val.2 m) := eq_copy ((h1 y ⟨a, ha⟩).trans hm)
  have h4 : n = m := eq_of_injective (f := fun y ↦ (f y).val.2 m) (by fun_prop) fun y y' h ↦
    hfi ((h3 y).trans ((congrArg (copy m) h).trans (h3 y').symm))
  subst h4
  rintro _ ⟨y, rfl⟩
  exact ⟨_, (h3 y).symm⟩

/-- A compact metrizable space without partial embeddings. -/
theorem exists_rigid : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧ Infinite X ∧ ∀ (W : Set X) (f : X → X), IsOpen W →
      ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x := by
  refine ⟨Rig, inferInstance, isCompact_iff_compactSpace.1 isClosed_rig.isCompact, inferInstance,
    ?_, fun W f hW hf hfi x hx ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, hab⟩ := nontrivial_continuum 0
    have : Nontrivial (Kn 0) := ⟨⟨a, ha⟩, ⟨b, hb⟩, fun h ↦ hab (congrArg Subtype.val h)⟩
    have : Infinite (Kn 0) := PreconnectedSpace.infinite
    exact Infinite.of_injective _ (copy_injective 0)
  · by_contra hne
    obtain ⟨U, V, hU, hV, hfU, hxV, hd⟩ := t2_separation hne
    have h1 : W ∩ V ∩ f ⁻¹' U ∈ 𝓝 x := Filter.inter_mem (Filter.inter_mem (hW.mem_nhds hx)
      (hV.mem_nhds hxV)) ((hf.continuousAt (hW.mem_nhds hx)).preimage_mem_nhds (hU.mem_nhds hfU))
    obtain ⟨n, hn⟩ := exists_copy_subset isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 h1⟩
    have hn' (y : Kn n) : copy n y ∈ W ∩ V ∩ f ⁻¹' U := interior_subset (hn ⟨y, rfl⟩)
    have h2 := range_subset (f := fun y ↦ f (copy n y))
      (hf.comp_continuous (continuous_copy n) fun y ↦ (hn' y).1.1)
      fun y y' h ↦ copy_injective n (hfi (hn' y).1.1 (hn' y').1.1 h)
    let y : Kn n := dd n 0
    obtain ⟨y', hy'⟩ := h2 ⟨y, rfl⟩
    have h3 := (hn' y').1.2
    rw [hy'] at h3
    exact disjoint_left.1 hd (hn' y).2 h3

end TopologyByExample.OpenProblems.Resolved.CircleChains

end
