/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Metrizable.Basic

/-!
# Shifting isolated points into a convergent sequence

Let `y` be a sequence of isolated points that converges to `p`, and let `e` be a closed discrete
sequence of isolated points. Shifting a tail of `e` into a tail of `y` is a homeomorphism. These
homeomorphisms converge to the identity in the compact-open topology, but their inverses do not.

## Main statements

* `CompactOpenShifts.not_compactOpenHomeoGroup`: inversion is not continuous in this situation.
* `CompactOpenShifts.compactSpace_of_dense_isolated`: a metrizable space with a dense set of
  isolated points whose homeomorphism group is topological in the compact-open topology is compact
  or discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactOpenShifts

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem continuous_extend {a : ℤ → X} (ha : Function.Injective a)
    (ho : ∀ n, IsOpen ({a n} : Set X)) {p : X} (hp : Tendsto a atTop (𝓝 p))
    (hs : ∀ x ≠ p, ∃ W ∈ 𝓝 x, ∀ᶠ n in atTop, a n ∉ W) (hc : ∀ n, IsClosed ({a n} : Set X))
    (hl : ∀ x, ∃ W ∈ 𝓝 x, {n : ℤ | n < 0 ∧ a n ∈ W}.Finite)
    (σ : Equiv.Perm ℤ) (hσ : Tendsto σ atTop atTop)
    [DecidablePred fun x ↦ x ∈ range a] :
    Continuous (σ.extendDomain (Equiv.ofInjective a ha)) := by
  have hv (n : ℤ) : σ.extendDomain (Equiv.ofInjective a ha) (a n) = a (σ n) :=
    σ.extendDomain_apply_image (Equiv.ofInjective a ha) n
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : x ∈ range a
  · obtain ⟨n, rfl⟩ := h
    rw [ContinuousAt, isOpen_singleton_iff_nhds_eq_pure _ |>.mp (ho n)]
    exact tendsto_pure_nhds _ _
  have hn (z : X) (h : z ∉ range a) : σ.extendDomain (Equiv.ofInjective a ha) z = z :=
    σ.extendDomain_apply_not_subtype _ h
  rw [ContinuousAt, hn x h]
  intro W hW
  obtain ⟨V, hV, hf⟩ : ∃ V ∈ 𝓝 x, {n | a n ∈ V ∧ a (σ n) ∉ W}.Finite := by
    obtain ⟨V, hV, hf⟩ := hl x
    by_cases hx : x = p
    · subst hx
      obtain ⟨N, hN⟩ := eventually_atTop.mp ((hp.comp hσ).eventually hW)
      refine ⟨V, hV, (hf.union (finite_Ico 0 N)).subset fun n ⟨h1, h2⟩ ↦ ?_⟩
      rcases lt_or_ge n 0 with h0 | h0
      · exact Or.inl ⟨h0, h1⟩
      · exact Or.inr ⟨h0, lt_of_not_ge fun h ↦ h2 (hN n h)⟩
    · obtain ⟨A, hA, hd⟩ := hs x hx
      obtain ⟨N, hN⟩ := eventually_atTop.mp hd
      refine ⟨V ∩ A, inter_mem hV hA,
        (hf.union (finite_Ico 0 N)).subset fun n ⟨h1, _⟩ ↦ ?_⟩
      rcases lt_or_ge n 0 with h0 | h0
      · exact Or.inl ⟨h0, h1.1⟩
      · exact Or.inr ⟨h0, lt_of_not_ge fun h ↦ hN n h h1.2⟩
  have hF : IsClosed (a '' {n | a n ∈ V ∧ a (σ n) ∉ W}) := by
    rw [← biUnion_of_singleton (a '' _), biUnion_image]
    exact hf.isClosed_biUnion fun n _ ↦ hc n
  have hO : (a '' {n | a n ∈ V ∧ a (σ n) ∉ W})ᶜ ∈ 𝓝 x :=
    (hF.isOpen_compl).mem_nhds fun ⟨n, _, hn⟩ ↦ h ⟨n, hn⟩
  rw [mem_map]
  filter_upwards [hW, hV, hO] with z hzW hzV hzO
  by_cases hz : z ∈ range a
  · obtain ⟨n, rfl⟩ := hz
    rw [mem_preimage, hv]
    by_contra hn
    exact hzO ⟨n, ⟨hzV, hn⟩, rfl⟩
  · rwa [mem_preimage, hn z hz]

private theorem exists_shift {a : ℤ → X} (ha : Function.Injective a)
    (ho : ∀ n, IsOpen ({a n} : Set X)) {p : X} (hp : Tendsto a atTop (𝓝 p))
    (hs : ∀ x ≠ p, ∃ W ∈ 𝓝 x, ∀ᶠ n in atTop, a n ∉ W) (hc : ∀ n, IsClosed ({a n} : Set X))
    (hl : ∀ x, ∃ W ∈ 𝓝 x, {n : ℤ | n < 0 ∧ a n ∈ W}.Finite) :
    ∃ f : X ≃ₜ X, (∀ n, f (a n) = a (n + 1)) ∧ ∀ x ∉ range a, f x = x := by
  classical
  let σ : Equiv.Perm ℤ := Equiv.addRight 1
  refine ⟨⟨σ.extendDomain (Equiv.ofInjective a ha),
    continuous_extend ha ho hp hs hc hl σ (tendsto_atTop_add_const_right _ _ tendsto_id),
    continuous_extend ha ho hp hs hc hl σ.symm (tendsto_atTop_add_const_right _ _ tendsto_id)⟩,
    fun n ↦ σ.extendDomain_apply_image (Equiv.ofInjective a ha) n,
    fun x hx ↦ σ.extendDomain_apply_not_subtype _ hx⟩

/-- Suppose that a sequence of open and closed points converges to `p` and is eventually outside
some neighbourhood of every other point, and that another such sequence is locally finite. Then
inversion of homeomorphisms is not continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_isClopen {p : X} {y e : ℕ → X}
    (hy : Function.Injective y) (he : Function.Injective e)
    (hyo : ∀ n, IsClopen ({y n} : Set X)) (heo : ∀ n, IsClopen ({e n} : Set X))
    (hyp : Tendsto y atTop (𝓝 p)) (hs : ∀ x ≠ p, ∃ W ∈ 𝓝 x, ∀ᶠ n in atTop, y n ∉ W)
    (hl : ∀ x, ∃ W ∈ 𝓝 x, {n | e n ∈ W}.Finite) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  obtain ⟨V, hV, hfV⟩ := hl p
  obtain ⟨V, hVV, hVo, hpV⟩ := mem_nhds_iff.mp hV
  replace hfV : {n | e n ∈ V}.Finite := hfV.subset fun n hn ↦ hVV hn
  obtain ⟨A, hA⟩ := eventually_atTop.mp (hyp.eventually (hVo.mem_nhds hpV))
  obtain ⟨B, hB⟩ : ∃ B, ∀ n ≥ B, e n ∉ V := by
    have := hfV.eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at this
    exact eventually_atTop.mp this
  let C := max A B
  let a (N : ℕ) (n : ℤ) : X := Int.casesOn n (fun k ↦ y (C + N + k)) fun k ↦ e (C + N + k)
  have hyV (n : ℕ) : y (C + n) ∈ V := hA _ (le_trans (le_max_left _ _) (Nat.le_add_right _ _))
  have heV (n : ℕ) : e (C + n) ∉ V := hB _ (le_trans (le_max_right _ _) (Nat.le_add_right _ _))
  have hne (N m n : ℕ) : y (C + N + m) ≠ e (C + N + n) := fun h ↦ by
    rw [Nat.add_assoc, Nat.add_assoc] at h
    exact heV _ (h ▸ hyV _)
  have ha (N : ℕ) : Function.Injective (a N) := by
    rintro (m | m) (n | n) hmn
    · have := hy hmn; congr 1; lia
    · exact (hne N m n hmn).elim
    · exact (hne N n m hmn.symm).elim
    · have := he hmn; congr 1; lia
  have hap (N : ℕ) : Tendsto (a N) atTop (𝓝 p) := by
    rw [← Nat.map_cast_int_atTop, tendsto_map'_iff]
    exact hyp.comp (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n (C + N)) tendsto_id)
  have hal (N : ℕ) (x : X) : ∃ W ∈ 𝓝 x, {n : ℤ | n < 0 ∧ a N n ∈ W}.Finite := by
    obtain ⟨W, hW, hf⟩ := hl x
    have hf' : {k | e (C + N + k) ∈ W}.Finite := 
      hf.preimage (f := fun k ↦ C + N + k) (add_right_injective _).injOn
    refine ⟨W, hW, (hf'.image Int.negSucc).subset ?_⟩
    rintro (n | n) ⟨h0, hn⟩
    · exact absurd h0 (by simp)
    · exact ⟨n, hn, rfl⟩
  have has (N : ℕ) (x : X) (hx : x ≠ p) : ∃ W ∈ 𝓝 x, ∀ᶠ n in atTop, a N n ∉ W := by
    obtain ⟨W, hW, h⟩ := hs x hx
    refine ⟨W, hW, ?_⟩
    rw [← Nat.map_cast_int_atTop, eventually_map]
    exact (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n (C + N)) tendsto_id).eventually h
  choose f hf hfix using fun N ↦ exists_shift (ha N)
    (by rintro (n | n); exacts [(hyo _).isOpen, (heo _).isOpen]) (hap N) (has N)
    (by rintro (n | n); exacts [(hyo _).isClosed, (heo _).isClosed]) (hal N)
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hlim : Tendsto f atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    have h1 : ∀ᶠ n in atTop, e n ∉ K := by
      choose W hW hWf using hl
      obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover W fun x _ ↦ hW x
      have : {n | e n ∈ K}.Finite := (t.finite_toSet.biUnion fun x _ ↦ hWf x).subset
        fun n hn ↦ by simpa using ht hn
      rw [← Nat.cofinite_eq_atTop]
      exact this.eventually_cofinite_notMem
    have h2 : ∀ᶠ n in atTop, y n ∈ K → y (n + 1) ∈ U := by
      by_cases hpK : p ∈ K
      · filter_upwards [(hyp.comp (tendsto_add_atTop_nat 1)).eventually
          (hU.mem_nhds (hKU hpK))] with n hn _ using hn
      · have hW (x : X) : ∃ W ∈ 𝓝 x, x ∈ K → ∀ᶠ n in atTop, y n ∉ W := by
          by_cases hx : x = p
          · exact ⟨univ, univ_mem, fun h ↦ (hpK (hx ▸ h)).elim⟩
          · obtain ⟨W, hW, h⟩ := hs x hx
            exact ⟨W, hW, fun _ ↦ h⟩
        choose W hW hWf using hW
        obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover W fun x _ ↦ hW x
        filter_upwards [(t.eventually_all).mpr fun x hx ↦ hWf x (htK x hx)] with n hn h
        obtain ⟨x, hx, hxn⟩ := mem_iUnion₂.mp (ht h)
        exact (hn x hx hxn).elim
    obtain ⟨M, hM⟩ := eventually_atTop.mp (h1.and h2)
    filter_upwards [eventually_ge_atTop M] with N hN x hx
    change f N x ∈ U
    by_cases hr : x ∈ range (a N)
    · obtain ⟨n | n, rfl⟩ := hr
      · refine (congrArg (· ∈ U) (hf N (Int.ofNat n))).mpr ?_
        exact (hM (C + N + n) (by lia)).2 hx
      · exact absurd hx (hM (C + N + n) (by lia)).1
    · rw [hfix N x hr]
      exact hKU hx
  have hinv := (h.continuous_symm.tendsto (Homeomorph.refl X)).comp hlim
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  have hK : IsCompact (insert p (range fun n ↦ y (C + n))) :=
    (hyp.comp (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n C) tendsto_id)).isCompact_insert_range
  obtain ⟨N, hN⟩ := (hinv _ hK V hVo (by
    rintro _ (rfl | ⟨n, rfl⟩)
    exacts [hpV, hyV n])).exists
  have h0 : (f N).symm (y (C + N)) = e (C + N) := by
    rw [Homeomorph.symm_apply_eq]
    exact (hf N (-1)).symm
  exact heV N (h0 ▸ hN (Or.inr ⟨N, rfl⟩))

/-- If a sequence of isolated points converges in a Hausdorff space and another one is locally
finite, then inversion of homeomorphisms is not continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup [T2Space X] {p : X} {y e : ℕ → X}
    (hy : Function.Injective y) (he : Function.Injective e)
    (hyo : ∀ n, IsOpen ({y n} : Set X)) (heo : ∀ n, IsOpen ({e n} : Set X))
    (hyp : Tendsto y atTop (𝓝 p)) (hl : ∀ x, ∃ W ∈ 𝓝 x, {n | e n ∈ W}.Finite) :
    ¬ CompactOpenHomeoGroup X := by
  refine not_compactOpenHomeoGroup_of_isClopen hy he (fun n ↦ ⟨isClosed_singleton, hyo n⟩)
    (fun n ↦ ⟨isClosed_singleton, heo n⟩) hyp (fun x hx ↦ ?_) hl
  obtain ⟨A, B, hA, hB, hxA, hpB, hd⟩ := t2_separation hx
  exact ⟨A, hA.mem_nhds hxA, (hyp.eventually (hB.mem_nhds hpB)).mono
    fun n hn h ↦ hd.le_bot ⟨h, hn⟩⟩

/-- A metrizable space with a dense set of isolated points whose homeomorphism group is topological
in the compact-open topology is compact or discrete. -/
theorem compactSpace_of_dense_isolated [MetrizableSpace X] [CompactOpenHomeoGroup X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (hD : ¬ DiscreteTopology X) : CompactSpace X := by
  let := metrizableSpaceMetric X
  by_contra hc
  obtain ⟨p, hp⟩ := not_forall.mp (discreteTopology_iff_isOpen_singleton.not.mp hD)
  obtain ⟨u, hu, hup⟩ := mem_closure_iff_seq_limit.mp (hd p)
  have hne (n : ℕ) : u n ≠ p := fun h ↦ hp (h ▸ hu n)
  have hdt : Tendsto (fun n ↦ (dist (u n) p)⁻¹) atTop atTop :=
    tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr
      ⟨tendsto_iff_dist_tendsto_zero.mp hup, .of_forall fun n ↦ dist_pos.mpr (hne n)⟩)
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop hdt
  have hs : ¬ SeqCompactSpace X := fun h ↦ hc (compactSpace_iff_seqCompactSpace.mpr h)
  obtain ⟨v, hv⟩ : ∃ v : ℕ → X,
      ∀ x, ∀ ψ : ℕ → ℕ, StrictMono ψ → ¬ Tendsto (v ∘ ψ) atTop (𝓝 x) := by
    by_contra! h
    exact hs ⟨fun v _ ↦ let ⟨x, ψ, h1, h2⟩ := h v; ⟨x, trivial, ψ, h1, h2⟩⟩
  choose w hw hwd using fun n : ℕ ↦
    hd.exists_dist_lt (v n) (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  have hwl (x : X) : ∃ W ∈ 𝓝 x, {n | w n ∈ W}.Finite := by
    by_contra! h
    have hcl : MapClusterPt x atTop w := by
      refine mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_
      rw [← Nat.cofinite_eq_atTop, frequently_cofinite_iff_infinite]
      exact h W hW
    obtain ⟨ψ, hψ, hψx⟩ := hcl.tendsto_subseq
    refine hv x ψ hψ ?_
    refine (tendsto_iff_of_dist ?_).mpr hψx
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hwd (ψ n)).le)
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp hψ.tendsto_atTop)
  have hE : (range w).Infinite := by
    intro hf
    refine infinite_univ (α := ℕ) ((hf.biUnion (t := fun x ↦ {m | w m = x}) fun x _ ↦ ?_).subset
      fun n _ ↦ mem_biUnion (mem_range_self n) rfl)
    obtain ⟨W, hW, hfW⟩ := hwl x
    exact hfW.subset fun m (hm : w m = x) ↦ show w m ∈ W from hm ▸ mem_of_mem_nhds hW
  let e := hE.natEmbedding
  refine not_compactOpenHomeoGroup (p := p) (y := u ∘ φ) (e := fun n ↦ e n)
    (fun m n hmn ↦ hm.injective (by simp_all)) (Subtype.val_injective.comp e.injective)
    (fun n ↦ hu _) (fun n ↦ ?_) (hup.comp hφ.tendsto_atTop) (fun x ↦ ?_) ‹_›
  · obtain ⟨m, hm⟩ := (e n).prop
    exact hm ▸ hw m
  · obtain ⟨W, hW, hf⟩ := hwl x
    refine ⟨W, hW, ((hf.image w).preimage (Subtype.val_injective.comp e.injective).injOn).subset ?_⟩
    intro n hn
    obtain ⟨m, hm⟩ := (e n).prop
    exact ⟨m, by simpa [hm] using hn, hm⟩

end TopologyByExample.CompactOpenShifts
