/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Selection

/-!
# Disjoint compact subsets with countably many layers

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

open Cardinal

private abbrev Bits := ℕ → Bool

private theorem bits_card : #Bits = 𝔠 := by
  rw [Bits, mk_arrow, lift_id, lift_id, mk_nat, mk_bool, two_power_aleph0]

private theorem bits_open {V : Set Bits} {x : Bits} (hx : V ∈ 𝓝 x) :
    ∃ f : Bits → Bits, Injective f ∧ range f ⊆ V := by
  rw [nhds_pi, Filter.mem_pi] at hx
  obtain ⟨I, hI, t, ht, h⟩ := hx
  obtain ⟨m, hm⟩ := hI.bddAbove
  let f (y : Bits) (n : ℕ) := if n ≤ m then x n else y (n - (m + 1))
  refine ⟨f, fun y z he ↦ funext fun j ↦ ?_, range_subset_iff.mpr fun y ↦ h fun n hn ↦ ?_⟩
  · have he' := congrFun he (j + (m + 1))
    have hu : ¬ j + (m + 1) ≤ m := by omega
    simpa [f, hu] using he'
  · simp only [f, ite_eq_left (hm hn)]
    exact mem_of_mem_nhds (ht n)

private theorem dense_avoid {D : Set Bits} (hd : Dense D) (t : Bits) :
    Dense (D \ {t}) := by
  intro x
  apply _root_.mem_closure_iff.mpr
  intro V ho hx
  obtain ⟨f, hf, hs⟩ := bits_open (ho.mem_nhds hx)
  have hn : (V \ {t}).Nonempty := by
    by_cases h : f (fun _ ↦ true) = t
    · refine ⟨_, hs (mem_range_self fun _ ↦ false), ?_⟩
      intro he
      have := congrFun (hf ((show f (fun _ ↦ false) = t from he).trans h.symm)) 0
      contradiction
    · exact ⟨_, hs (mem_range_self fun _ ↦ true), h⟩
  obtain ⟨y, hy, hD⟩ := hd.inter_open_nonempty _ (ho.sdiff isClosed_singleton) hn
  exact ⟨y, hy.1, hD, hy.2⟩

private structure Cube where
  map : Bits → ℝ
  cont : Continuous map
  inj : Injective map
  irr : ∀ x, Irrational (map x)

private theorem exists_cube {U : Set ℝ} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ c : Cube, range c.map ⊆ U := by
  let Q := range (fun q : ℚ ↦ (q : ℝ))
  let Y := U ∩ Qᶜ
  have hQ : Q.Countable := countable_range _
  have : PolishSpace Y := (ho.isGδ.inter hQ.isGδ_compl).polishSpace
  have hu : ¬ Y.Countable := by
    intro h
    obtain ⟨a, b, hab, hs⟩ := ho.exists_Ioo_subset hn
    have hc : (Ioo a b).Countable := (hQ.union h).mono fun x hx ↦
      or_iff_not_imp_left.mpr fun h' ↦ ⟨hs hx, h'⟩
    have h' := le_aleph0_iff_set_countable.mpr hc
    rw [mk_Ioo_real hab] at h'
    exact aleph0_lt_continuum.not_ge h'
  have hY : ¬ (univ : Set Y).Countable := fun h ↦ hu (by simpa using h.image Subtype.val)
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hY
  exact ⟨⟨Subtype.val ∘ f, continuous_subtypeVal.comp hf, Subtype.val_injective.comp hi,
    fun t ↦ (f t).prop.2⟩, range_subset_iff.mpr fun t ↦ (f t).prop.1⟩

private theorem cubes :
    ∃ c : ℕ → Cube, Pairwise (Disjoint on fun n ↦ range (c n).map) ∧
      ∀ U : Set ℝ, IsOpen U → U.Nonempty → ∃ n, range (c n).map ⊆ U := by
  obtain ⟨b, hb, he, hb'⟩ := exists_countable_basis ℝ
  have hbn : b.Nonempty := by
    obtain ⟨U, hu, _⟩ := hb'.exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
    exact ⟨U, hu⟩
  obtain ⟨B, hB⟩ := hb.exists_surjective hbn
  have hstep (n : ℕ) (f : Fin n → Cube) :
      ∃ q : Cube, range q.map ⊆ (B n).val ∧ ∀ m, Disjoint (range (f m).map) (range q.map) := by
    let V := ⋃ m, range (f m).map
    have hv : IsClosed V :=
      isClosed_iUnion_of_finite fun m ↦ (isCompact_range (f m).cont).isClosed
    have ho := hb'.isOpen (B n).prop
    have hn : (B n).val.Nonempty :=
      ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ (B n).prop)
    obtain ⟨x, hx, hq⟩ := Dense.inter_open_nonempty (Rat.denseRange_cast (𝕜 := ℝ)) _ ho hn
    have hnv : x ∉ V := by
      intro h
      obtain ⟨m, t, rfl⟩ := mem_iUnion.mp h
      exact (f m).irr t hq
    obtain ⟨q, hq'⟩ := exists_cube (ho.sdiff hv) ⟨x, hx, hnv⟩
    exact ⟨q, hq'.trans sdiff_subset, fun m ↦ disjoint_left.mpr fun _ h1 h2 ↦
      (hq' h2).2 (mem_iUnion.mpr ⟨m, h1⟩)⟩
  choose step hsub hdis using hstep
  let c := Nat.strongRec (motive := fun _ ↦ Cube)
    fun n f ↦ step n (fun m ↦ f m m.prop)
  have hc (n) : c n = step n (fun m ↦ c m) := Nat.strongRec_eq _ _
  have hd (i j) (h : i < j) : Disjoint (range (c i).map) (range (c j).map) := by
    rw [hc j]
    exact hdis j (fun m ↦ c m) ⟨i, h⟩
  refine ⟨c, fun i j hn ↦ hn.lt_or_gt.elim (hd _ _) (fun h ↦ (hd _ _ h).symm), ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, _, hs⟩ := hb'.exists_subset_of_mem_open hx ho
  obtain ⟨n, hn⟩ := hB ⟨V, hv⟩
  refine ⟨n, ?_⟩
  rw [hc n]
  exact (hsub n _).trans (by rw [hn]; exact hs)

private def interleave (b : Bits × Bits) (n : ℕ) :=
  if (Nat.unpair n).1 = 0 then b.1 (Nat.unpair n).2 else b.2 (Nat.unpair n).2

private theorem interleave_inj : Injective interleave := by
  intro a b h
  apply Prod.ext
  · exact funext fun n ↦ by simpa [interleave] using congrFun h (Nat.pair 0 n)
  · exact funext fun n ↦ by simpa [interleave] using congrFun h (Nat.pair 1 n)

private theorem interleave_cont : Continuous interleave := by
  apply continuous_pi
  intro n
  unfold interleave
  exact continuous_if_const _ (fun _ ↦ (continuous_apply _).comp continuous_fst)
    (fun _ ↦ (continuous_apply _).comp continuous_snd)

private theorem labels : ∃ f : Obstacles → Bits, Injective f := by
  let g : Obstacles → {A : Set (ℝ × ℝ) // MeasurableSet A} :=
    fun i ↦ ⟨i.val, i.prop.1.measurableSet⟩
  have hg : Injective g := fun _ _ h ↦ Subtype.ext (Subtype.mk.inj h)
  have hb := (mk_le_of_injective hg).trans (borel_bound _)
  rw [← bits_card] at hb
  obtain ⟨f⟩ := (Cardinal.le_def Obstacles Bits).mp hb
  exact ⟨f, f.injective⟩

/-- Pairwise disjoint compact subsets of the horizontal projections of the
obstacles. The layers cut each of these compacta in large sets. -/
structure Columns where
  /-- Countably many closed layers. -/
  L : ℕ → Set ℝ
  /-- Compact horizontal projections. -/
  H : Obstacles → Set ℝ
  closed : ∀ n, IsClosed (L n)
  disjoint : Pairwise (Disjoint on L)
  compact : ∀ i, IsCompact (H i)
  nonempty : ∀ i, (H i).Nonempty
  sub : ∀ i, H i ⊆ Prod.fst '' i.val
  irr : ∀ i, ∀ x ∈ H i, Irrational x
  apart : Pairwise (Disjoint on H)
  wide : ∀ i V, IsOpen V → (V ∩ H i).Nonempty →
    ∀ n, ∃ m, m ≠ n ∧ 𝔠 ≤ #↥(V ∩ H i ∩ L m)

/-- Use three Cantor coordinates. The first identifies the obstacle, the second
identifies a layer, and the third supplies continuum many horizontal positions. -/
theorem exists_columns : Nonempty Columns := by
  obtain ⟨c, hdis, hc⟩ := cubes
  choose b hb using fun i : Obstacles ↦
    hc (interior (Prod.fst '' i.val)) isOpen_interior i.prop.2
  obtain ⟨z, hz⟩ := labels
  obtain ⟨D, hD, hd⟩ := exists_countable_dense Bits
  have := hD.to_subtype
  have := hd.nonempty.to_subtype
  let := Encodable.ofCountable (ℕ × D)
  let := Denumerable.ofEncodableOfInfinite (ℕ × D)
  let e := (Denumerable.eqv (ℕ × D)).symm
  let r (n : ℕ) (u : Bits × Bits × Bits) :=
    (c n).map (interleave (u.1, interleave u.2))
  have hr (n) : Continuous (r n) := (c n).cont.comp
    (interleave_cont.comp (continuous_fst.prodMk (interleave_cont.comp continuous_snd)))
  have inj {n m} {u v} (he : r n u = r m v) : n = m ∧ u = v := by
    obtain rfl : n = m := by_contra fun hn ↦ disjoint_left.mp (hdis hn)
      (mem_range_self _) ⟨_, he.symm⟩
    have he' := interleave_inj ((c n).inj he)
    exact ⟨rfl, Prod.ext (Prod.mk.inj he').1 (interleave_inj (Prod.mk.inj he').2)⟩
  let L (n : ℕ) := range (fun p : Bits × Bits ↦ r (e n).1 (p.1, (e n).2.val, p.2))
  let H (i : Obstacles) := range (fun p : Bits × Bits ↦ r (b i) (z i, p))
  refine ⟨{
    L := L
    H := H
    closed := fun n ↦ (isCompact_range ((hr (e n).1).comp
      (continuous_fst.prodMk (continuous_const.prodMk continuous_snd)))).isClosed
    disjoint := ?_
    compact := fun i ↦ isCompact_range
      ((hr (b i)).comp (continuous_const.prodMk continuous_id))
    nonempty := fun _ ↦ range_nonempty _
    sub := fun i ↦ range_subset_iff.mpr fun _ ↦ interior_subset (hb i (mem_range_self _))
    irr := ?_
    apart := ?_
    wide := ?_
  }⟩
  · intro n m hn
    apply disjoint_left.mpr
    rintro _ ⟨p, rfl⟩ ⟨q, he⟩
    obtain ⟨he₁, he₂⟩ := inj he
    exact hn (e.injective (Prod.ext he₁ (Subtype.ext
      (congrArg (fun u ↦ u.2.1) he₂)))).symm
  · rintro i _ ⟨p, rfl⟩
    exact (c _).irr _
  · intro i j hn
    apply disjoint_left.mpr
    rintro _ ⟨p, rfl⟩ ⟨q, he⟩
    exact hn (hz (congrArg Prod.fst (inj he).2)).symm
  · rintro i V ho ⟨_, hv, ⟨⟨t, u⟩, rfl⟩⟩ n
    have ho' : IsOpen {a : Bits | r (b i) (z i, a, u) ∈ V} :=
      ho.preimage ((hr _).comp (continuous_const.prodMk (continuous_id.prodMk continuous_const)))
    obtain ⟨a, ha, hD, hn⟩ := (dense_avoid hd (e n).2.val).inter_open_nonempty _ ho' ⟨t, hv⟩
    let m := e.symm (b i, ⟨a, hD⟩)
    have hm : e m = (b i, ⟨a, hD⟩) := e.apply_symm_apply _
    have hmn : m ≠ n := by
      intro he
      rw [he] at hm
      exact hn (congrArg (fun p : ℕ × D ↦ p.2.val) hm.symm)
    have ho'' : IsOpen {v : Bits | r (b i) (z i, a, v) ∈ V} :=
      ho.preimage ((hr _).comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)))
    obtain ⟨f, hf, hs⟩ := bits_open (ho''.mem_nhds (show r (b i) (z i, a, u) ∈ V from ha))
    let g (v : Bits) := r (b i) (z i, a, f v)
    have hsub (v) : g v ∈ V ∩ H i ∩ L m := by
      refine ⟨⟨hs (mem_range_self v), ⟨(a, f v), rfl⟩⟩, ⟨(z i, f v), ?_⟩⟩
      dsimp only
      rw [hm]
    refine ⟨m, hmn, ?_⟩
    rw [← bits_card]
    apply mk_le_of_injective (f := fun v ↦ (⟨g v, hsub v⟩ : ↥(V ∩ H i ∩ L m)))
    intro v w he
    exact hf (congrArg (fun u ↦ u.2.2) (inj (show g v = g w from Subtype.mk.inj he)).2)

end TopologyByExample.OpenProblems.TierS.Op0081
