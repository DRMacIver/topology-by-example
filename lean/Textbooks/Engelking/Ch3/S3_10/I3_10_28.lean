import Engelking.Glossary.Ch3
open Set Topology Filter
namespace Engelking

universe u

/-- A family `A` of subsets of `Z`, indexed by `ℕ`, is locally finite at every point when only the
indices in `S0` are counted. -/
private abbrev LFOn {Z : Type*} [TopologicalSpace Z] (S0 : Set ℕ) (A : ℕ → Set Z) : Prop :=
  ∀ z : Z, ∃ N : Set Z, IsOpen N ∧ z ∈ N ∧ {s : ℕ | s ∈ S0 ∧ (N ∩ A s).Nonempty}.Finite

/-- Tube-type lemma: if the boxes `A s × B s` are locally finite and `Z ⊆ Y` is compact, then the
sets `A s` with `Z ∩ cl (B s) ≠ ∅` are locally finite. -/
private lemma lfOn_closure_of_compact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (A : ℕ → Set X) (B : ℕ → Set Y)
    (hlf : LFOn (univ : Set ℕ) (fun s => A s ×ˢ B s)) (Z : Set Y) (hZ : IsCompact Z) :
    LFOn {s : ℕ | (Z ∩ closure (B s)).Nonempty} A := by
  intro x
  have hbox : ∀ z : Y, ∃ G : Set X, ∃ H : Set Y, IsOpen G ∧ IsOpen H ∧ x ∈ G ∧ z ∈ H ∧
      {s : ℕ | ((G ×ˢ H) ∩ (A s ×ˢ B s)).Nonempty}.Finite := by
    intro z
    obtain ⟨T, hTo, hxzT, hfin⟩ := hlf (x, z)
    obtain ⟨G, H, hG, hH, hxG, hzH, hGH⟩ := isOpen_prod_iff.1 hTo x z hxzT
    refine ⟨G, H, hG, hH, hxG, hzH, hfin.subset ?_⟩
    rintro s ⟨p, hp1, hp2⟩
    exact ⟨Set.mem_univ s, p, hGH hp1, hp2⟩
  choose G H hG hH hxG hzH hfin using hbox
  obtain ⟨t, -, htcov⟩ := hZ.elim_nhds_subcover H (fun z _ => (hH z).mem_nhds (hzH z))
  refine ⟨⋂ z ∈ t, G z, isOpen_biInter_finset (fun z _ => hG z), mem_iInter₂.2 fun z _ => hxG z, ?_⟩
  refine ((Finset.finite_toSet t).biUnion fun z _ => hfin z).subset ?_
  rintro s ⟨⟨w, hwZ, hwcl⟩, a, haN, has⟩
  obtain ⟨z, hzt, hwz⟩ := mem_iUnion₂.1 (htcov hwZ)
  obtain ⟨b, hbH, hbB⟩ := mem_closure_iff.1 hwcl (H z) (hH z) hwz
  have haG : a ∈ G z := mem_iInter₂.1 haN z hzt
  exact Set.mem_biUnion (Finset.mem_coe.2 hzt) ⟨(a, b), ⟨haG, hbH⟩, has, hbB⟩

/-- Engelking 3.10.12 for sequential spaces (box lemma): if `A s × B s` is locally finite, then there is an
infinite set of indices on which `A` or `B` is locally finite. -/
private lemma box_lemma {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    [SequentialSpace Y] (A : ℕ → Set X) (B : ℕ → Set Y)
    (hlf : LFOn (univ : Set ℕ) (fun s => A s ×ˢ B s)) :
    ∃ S0 : Set ℕ, S0.Infinite ∧ (LFOn S0 A ∨ LFOn S0 B) := by
  by_cases hcl : ∃ y : Y, ∀ H : Set Y, IsOpen H → y ∈ H → {s : ℕ | (H ∩ B s).Nonempty}.Infinite
  · obtain ⟨y, hy⟩ := hcl
    by_cases hS : {s : ℕ | y ∈ closure (B s)}.Infinite
    · refine ⟨{s : ℕ | y ∈ closure (B s)}, hS, Or.inl ?_⟩
      have h := lfOn_closure_of_compact A B hlf {y} isCompact_singleton
      simp only [Set.singleton_inter_nonempty] at h
      exact h
    · have hSfin : {s : ℕ | y ∈ closure (B s)}.Finite := Set.not_infinite.1 hS
      obtain ⟨Bp, hBp⟩ : ∃ Bp : Set Y,
          Bp = ⋃ s ∈ {s : ℕ | y ∉ closure (B s)}, closure (B s) := ⟨_, rfl⟩
      have hyBp : y ∈ closure Bp := by
        rw [mem_closure_iff]
        intro o ho hyo
        obtain ⟨s, hs1, hs2⟩ := ((hy o ho hyo).sdiff hSfin).nonempty
        obtain ⟨b, hbo, hbB⟩ := hs1
        refine ⟨b, hbo, ?_⟩
        rw [hBp]
        exact mem_iUnion₂.2 ⟨s, hs2, subset_closure hbB⟩
      have hyBp' : y ∉ Bp := by
        rw [hBp]
        intro h
        obtain ⟨s, hs, hyc⟩ := mem_iUnion₂.1 h
        exact hs hyc
      have hBp_not_closed : ¬ IsClosed Bp := fun hc => hyBp' (by rw [← hc.closure_eq]; exact hyBp)
      obtain ⟨x, p, hxB, hxp, hpB⟩ : ∃ (x : ℕ → Y) (p : Y),
          (∀ n, x n ∈ Bp) ∧ Tendsto x atTop (𝓝 p) ∧ p ∉ Bp := by
        by_contra hcon
        apply hBp_not_closed
        apply isSeqClosed_iff_isClosed.1
        intro x p hx hp
        by_contra hpB
        exact hcon ⟨x, p, hx, hp, hpB⟩
      obtain ⟨Z, hZdef⟩ : ∃ Z : Set Y, Z = insert p (range x) := ⟨_, rfl⟩
      have hZ : IsCompact Z := by
        rw [hZdef]
        exact hxp.isCompact_insert_range
      have hxZ : ∀ n, x n ∈ Z := fun n => by
        rw [hZdef]
        exact mem_insert_of_mem _ (mem_range_self n)
      have hS0 : {s : ℕ | (Z ∩ closure (B s)).Nonempty}.Infinite := by
        intro hfin
        have hEq : Z ∩ Bp = ⋃ s ∈ ({s : ℕ | (Z ∩ closure (B s)).Nonempty} ∩
            {s : ℕ | y ∉ closure (B s)}), (Z ∩ closure (B s)) := by
          ext w
          constructor
          · rintro ⟨hwZ, hwB⟩
            rw [hBp] at hwB
            obtain ⟨s, hs, hwc⟩ := mem_iUnion₂.1 hwB
            exact mem_iUnion₂.2 ⟨s, ⟨⟨w, hwZ, hwc⟩, hs⟩, hwZ, hwc⟩
          · intro hw
            obtain ⟨s, ⟨-, hs⟩, hwZ, hwc⟩ := mem_iUnion₂.1 hw
            refine ⟨hwZ, ?_⟩
            rw [hBp]
            exact mem_iUnion₂.2 ⟨s, hs, hwc⟩
        have hclosed : IsClosed (Z ∩ Bp) := by
          rw [hEq]
          exact Set.Finite.isClosed_biUnion (hfin.inter_of_left _)
            fun s _ => (hZ.inter_right isClosed_closure).isClosed
        have hpmem : p ∈ Z ∩ Bp :=
          hclosed.mem_of_tendsto hxp
            (Eventually.of_forall fun n => (⟨hxZ n, hxB n⟩ : x n ∈ Z ∩ Bp))
        exact hpB hpmem.2
      exact ⟨{s : ℕ | (Z ∩ closure (B s)).Nonempty}, hS0,
        Or.inl (lfOn_closure_of_compact A B hlf Z hZ)⟩
  · refine ⟨univ, Set.infinite_univ, Or.inr ?_⟩
    intro y
    by_contra hno
    apply hcl
    refine ⟨y, fun H hH hyH => ?_⟩
    intro hfin
    refine hno ⟨H, hH, hyH, hfin.subset ?_⟩
    rintro s ⟨-, hs⟩
    exact hs

/-- A pseudocompact space has no infinite locally finite family of nonempty open sets (indexed by
an infinite set of indices). -/
private lemma not_lfOn_of_pseudocompact {Z : Type*} [TopologicalSpace Z]
    (hZ : IsPseudocompactSpace Z) (A : ℕ → Set Z) (hopen : ∀ n, IsOpen (A n))
    (hne : ∀ n, (A n).Nonempty) (S0 : Set ℕ) (hS0 : S0.Infinite) (hloc : LFOn S0 A) : False := by
  obtain ⟨e, he_mem, he_inj⟩ : ∃ e : ℕ → ℕ, (∀ n, e n ∈ S0) ∧ Function.Injective e :=
    ⟨fun n => (Set.Infinite.natEmbedding S0 hS0 n : ℕ),
      fun n => (Set.Infinite.natEmbedding S0 hS0 n).2,
      fun a b h => (Set.Infinite.natEmbedding S0 hS0).injective (Subtype.ext h)⟩
  have hF : ∀ z : Z, ∃ N : Set Z, IsOpen N ∧ z ∈ N ∧
      {n : ℕ | (N ∩ A (e n)).Nonempty}.Finite := by
    intro z
    obtain ⟨N, hN, hzN, hfin⟩ := hloc z
    refine ⟨N, hN, hzN, (hfin.preimage he_inj.injOn).subset ?_⟩
    rintro n ⟨w, hwN, hwA⟩
    exact ⟨he_mem n, w, hwN, hwA⟩
  choose q hq using fun n => hne (e n)
  obtain ⟨hTZ, hbd⟩ := hZ
  obtain ⟨-, hsep⟩ := hTZ
  have hφ : ∀ n, ∃ φ : Z → unitInterval, Continuous φ ∧ φ (q n) = 0 ∧
      ∀ w ∈ (A (e n))ᶜ, φ w = 1 :=
    fun n => hsep (q n) (A (e n))ᶜ (isClosed_compl_iff.2 (hopen (e n))) (fun h => h (hq n))
  choose φ hφc hφ0 hφ1 using hφ
  have hg_zero : ∀ n w, (1 - ((φ n w : unitInterval) : ℝ)) ≠ 0 → w ∈ A (e n) := by
    intro n w hw
    by_contra hwA
    apply hw
    rw [hφ1 n w hwA]
    simp
  have hg_nonneg : ∀ n w, 0 ≤ 1 - ((φ n w : unitInterval) : ℝ) :=
    fun n w => sub_nonneg.2 (φ n w).2.2
  have hg_cont : ∀ n : ℕ, Continuous fun w : Z => (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ)) :=
    fun n => continuous_const.mul (continuous_const.sub (continuous_subtype_val.comp (hφc n)))
  have hlfsupp : LocallyFinite fun n : ℕ =>
      Function.support (fun w : Z => (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ))) := by
    intro z
    obtain ⟨N, hN, hzN, hfin⟩ := hF z
    refine ⟨N, hN.mem_nhds hzN, hfin.subset ?_⟩
    rintro n ⟨w, hwS, hwN⟩
    exact ⟨w, hwN, hg_zero n w (right_ne_zero_of_mul (Function.mem_support.1 hwS))⟩
  have hfunc_cont : Continuous fun w : Z => ∑ᶠ n : ℕ, (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ)) :=
    continuous_finsum hg_cont hlfsupp
  have hsum : ∀ n : ℕ, (n : ℝ) ≤ ∑ᶠ m : ℕ, (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ)) := by
    intro n
    obtain ⟨N, hN, hqN, hfin⟩ := hF (q n)
    have hsupp : Function.support (fun m : ℕ => (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ)))
        ⊆ ↑(insert n hfin.toFinset) := by
      intro m hm
      have hm' := right_ne_zero_of_mul (Function.mem_support.1 hm)
      rw [Finset.mem_coe, Finset.mem_insert]
      right
      rw [Set.Finite.mem_toFinset]
      exact ⟨q n, hqN, hg_zero m (q n) hm'⟩
    rw [finsum_eq_sum_of_support_subset _ hsupp]
    have hmem : n ∈ insert n hfin.toFinset := Finset.mem_insert_self _ _
    have hval : (n : ℝ) * (1 - ((φ n (q n) : unitInterval) : ℝ)) = n := by
      rw [hφ0 n]
      simp
    calc (n : ℝ) = (fun m : ℕ => (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ))) n := hval.symm
      _ ≤ _ := Finset.single_le_sum (fun m _ => mul_nonneg (Nat.cast_nonneg m) (hg_nonneg m (q n))) hmem
  obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hbd _ hfunc_cont)).1
  have h1 : (∑ᶠ m : ℕ, (m : ℝ) * (1 - ((φ m (q (⌈M⌉₊ + 1)) : unitInterval) : ℝ))) ≤ M :=
    hM ⟨q (⌈M⌉₊ + 1), rfl⟩
  have h2 := hsum (⌈M⌉₊ + 1)
  have h3 := Nat.le_ceil M
  push_cast at h2
  linarith

/-- Pseudocompactness of a Tychonoff space gives Hausdorffness. -/
private lemma t2Space_of_pseudocompact {Y : Type*} [TopologicalSpace Y]
    (hY : IsPseudocompactSpace Y) : T2Space Y := by
  obtain ⟨ht, -⟩ := hY
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 ht
  have := h1
  have := h2
  infer_instance

/-- If `X` and `Y` are pseudocompact and `Y` is sequential, every continuous `f : X × Y → ℝ` is bounded
above. -/
private lemma bddAbove_of_pseudocompact_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SequentialSpace Y] (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y)
    (f : X × Y → ℝ) (hf : Continuous f) : BddAbove (Set.range f) := by
  have := t2Space_of_pseudocompact hY
  by_contra hnot
  rw [not_bddAbove_iff] at hnot
  have hp : ∀ n : ℕ, ∃ w : X × Y, 3 * (n : ℝ) < f w := fun n => by
    obtain ⟨_, ⟨w, rfl⟩, hw⟩ := hnot (3 * (n : ℝ))
    exact ⟨w, hw⟩
  choose p hp using hp
  have hVo : ∀ n : ℕ, IsOpen (f ⁻¹' Set.Ioo (f (p n) - 1) (f (p n) + 1)) :=
    fun n => isOpen_Ioo.preimage hf
  have hpV : ∀ n : ℕ, p n ∈ f ⁻¹' Set.Ioo (f (p n) - 1) (f (p n) + 1) :=
    fun n => Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨by linarith, by linarith⟩)
  choose U W hU hW hpU hpW hsub using
    fun n : ℕ => isOpen_prod_iff.1 (hVo n) (p n).1 (p n).2 (hpV n)
  have hUne : ∀ n, (U n).Nonempty := fun n => ⟨(p n).1, hpU n⟩
  have hWne : ∀ n, (W n).Nonempty := fun n => ⟨(p n).2, hpW n⟩
  have hlfbox : LFOn (univ : Set ℕ) (fun n => U n ×ˢ W n) := by
    intro z
    refine ⟨f ⁻¹' Set.Ioo (f z - 1) (f z + 1), isOpen_Ioo.preimage hf,
      Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨by linarith, by linarith⟩), ?_⟩
    refine (Set.finite_Iio ⌈(f z + 2) / 3⌉₊).subset ?_
    rintro n ⟨-, w, hwN, hwB⟩
    obtain ⟨h3, h4⟩ := Set.mem_Ioo.1 (Set.mem_preimage.1 hwN)
    obtain ⟨h1, _⟩ := Set.mem_Ioo.1 (Set.mem_preimage.1 (hsub n hwB))
    have h5 := hp n
    exact Set.mem_Iio.2 (Nat.lt_ceil.2 (by linarith))
  obtain ⟨S0, hS0, hcase⟩ := box_lemma U W hlfbox
  rcases hcase with h | h
  · exact (not_lfOn_of_pseudocompact hX U hU hUne S0 hS0 h).elim
  · exact (not_lfOn_of_pseudocompact hY W hW hWne S0 hS0 h).elim

/-- Engelking 3.10.28. The Cartesian product of a pseudocompact space `X` and a pseudocompact sequential
space `Y` is pseudocompact. -/
theorem isPseudocompactSpace_prod' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y) (hYseq : IsSequentialSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  have : SequentialSpace Y := isSequentialSpace_iff.1 hYseq
  refine ⟨?_, fun f hf => ?_⟩
  · obtain ⟨hX1, hX2⟩ := isTychonoff_iff.1 hX.1
    obtain ⟨hY1, hY2⟩ := isTychonoff_iff.1 hY.1
    have := hX1
    have := hX2
    have := hY1
    have := hY2
    exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  · have hbdd := bddAbove_of_pseudocompact_prod hX hY f hf
    have hbdd' := bddAbove_of_pseudocompact_prod hX hY (fun z => -f z) hf.neg
    refine isBoundedFunction_iff.2 ⟨hbdd, ?_⟩
    obtain ⟨M, hM⟩ := hbdd'
    refine ⟨-M, ?_⟩
    rintro _ ⟨z, rfl⟩
    have hz : -f z ≤ M := hM ⟨z, rfl⟩
    linarith

end Engelking
