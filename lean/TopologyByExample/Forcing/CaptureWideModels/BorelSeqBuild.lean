/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage
public import TopologyByExample.Forcing.CaptureWideModels.FanLiftStep

/-!
# Lifting `BorelGuideLiftSeq` to maximal Borel guides across `ReadTableTower`

Given a `ReadTableTower M X` and a `BorelGuideLiftSeq W₀ X l B₀` in the
stage-0 extension `W₀ = M[G₀]`, we lift every guide `r ∈ aleph1In W₀` to a
guide `liftedGuide` in every higher extension `W_n = M[G_n]` (with generic
tuple `x_n = val G_n (T.z_name n)`), proving:

1. `evalCodeOn_nonpos_false_zero`: every non-positive `W₀`-Borel set in `n`
   variables misses `x_n` in every `T.order n`-generic projecting to `G₀`.
2. `liftedGuide_subset_succ`: `F_r^{(n)} ⊆ F_r^{(n + k)}` for every
   `r ∈ aleph1In W₀` (using `BorelGuideLiftSeq.padRight_disagree_nonpos` and
   `T.z_dropLast`).
3. `liftedGuide_indep_on_set`: independence of `Borel` code representation
   over any `W₀`-Borel witness set `U` containing `x_n` (using
   `BorelGuideLiftSeq.disagree_nonpos`).
4. `liftedGuide_top_mem`, `liftedGuide_inter_mem`, and `liftedGuide_decide`:
   pointwise `BorelFilter` and `IsBorelUltra` axioms for `liftedGuide` using
   `top_mem_Φ`, `inter_mem_Φ`, and `decide_mem_Φ` on `BorelGuideLiftSeq`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureBorelStep

/-! ### 1. Non-positive `W₀`-Borel sets miss `val G_n (T.z_name n)` -/

/-- For any `T : ReadTableTower M X`, every non-positive `W₀`-Borel code in
`n` variables misses `val G_n (T.z_name n)` in every `T.order n`-generic `G_n`
projecting to `G₀`. -/
theorem evalCodeOn_nonpos_false_zero {M : CTM.{u}} {X : ZFSet.{u}}
    (T : ReadTableTower M X) (n : ℕ)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    {C S : ZFSet.{u}} (hCm : C ∈ (M.extend (T.order 0) hG₀).carrier)
    (hEv : HasEval (M.extend (T.order 0) hG₀).carrier X (zfNat n) C S)
    (hnp : ¬ Positive (M.extend (T.order 0) hG₀).carrier X (zfNat n) S) :
    ¬ evalCodeOn (M.extend (T.order n) hG_n).carrier n C (val G_n (T.z_name n)) := by
  have hdrop := dropFirst_zero_eq_fls cantorRealsIn_mem (T.z_mem_tuples n G_n hG_n)
  have h := T.code_nonpos_false 0 n G₀ hG₀ C S hCm hEv hnp G_n
    (by simpa [Nat.zero_add] using hG_n)
    (by simpa [Nat.zero_add] using hproj)
  have h' : ¬ evalCodeOn (M.extend (T.order n) hG_n).carrier n C
      (dropFirst 0 n (val G_n (T.z_name n))) := by
    simpa [Nat.zero_add] using h
  rwa [hdrop] at h'

/-! ### 2. Lifted Borel guides `liftedGuide` -/

/-- A positive Borel set `A ∈ positives W_n X (zfNat l)` below `B₀` lies in
the `n`-th lifted guide at index `r` iff it has a `W₀`-Borel code
`R ∈ borel W₀ X (zfNat (n + l))` evaluated at `x_n` with `x_n ∈ Φ_r(n)(R)`. -/
def liftedGuide (W₀ W_n : Set ZFSet.{u}) [TransitiveModel W₀] [TransitiveModel W_n]
    (X B₀ Φ_tab r x_n : ZFSet.{u}) (l n : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ A ⊆ B₀ ∧
    ∃ R ∈ borel W₀ X (zfNat (n + l)),
      (∀ z ∈ B₀, z ∈ A ↔ concatTuple n l x_n z ∈ R) ∧
      x_n ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat n))) R)
    (positives W_n X (zfNat l))

/-- Membership characterization for `liftedGuide`. -/
theorem mem_liftedGuide {W₀ W_n : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W_n]
    {X B₀ Φ_tab r x_n A : ZFSet.{u}} {l n : ℕ} :
    A ∈ liftedGuide W₀ W_n X B₀ Φ_tab r x_n l n ↔
      A ∈ positives W_n X (zfNat l) ∧ A ⊆ B₀ ∧
      ∃ R ∈ borel W₀ X (zfNat (n + l)),
        (∀ z ∈ B₀, z ∈ A ↔ concatTuple n l x_n z ∈ R) ∧
        x_n ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat n))) R :=
  ZFSet.mem_sep

/-- Helper: right-padding map `((n + k) + l) → (n + l)` dropping coordinates `n, …, n + k - 1`. -/
private def padDropMap (n k l : ℕ) : Fin (n + l) → Fin ((n + k) + l) := fun i ↦
  if h : i.val < n then ⟨i.val, by omega⟩ else ⟨i.val + k, by have := i.isLt; omega⟩

/-- Helper: `reindexTuple ((n + k) + l) (n + l) (padDropMap n k l)` maps
`concatTuple (n + k) l u z` to `concatTuple n l (drop u) z`. -/
private theorem reindex_padDrop_concat {V : Set ZFSet.{u}} [TransitiveModel V]
    {X : ZFSet.{u}} (hx : X ∈ V) {n k l : ℕ} {u z : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat (n + k))) (hz : z ∈ tuples V X (zfNat l)) :
    reindexTuple ((n + k) + l) (n + l) (padDropMap n k l) (concatTuple (n + k) l u z) =
      concatTuple n l (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u) z := by
  have hdrop := reindexTuple_mem_tuples hx (Fin.castLE (Nat.le_add_right n k)) hu
  have hct1 := concatTuple_mem_tuples hx hu hz
  have hct2 := concatTuple_mem_tuples hx hdrop hz
  refine func_ext
    ((mem_tuples hx (zfNat_mem_omega (n + l))).mp
      (reindexTuple_mem_tuples hx (padDropMap n k l) hct1))
    ((mem_tuples hx (zfNat_mem_omega (n + l))).mp hct2) fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple (padDropMap n k l) _ i]
  change apply (zfFinSeq ((n + k) + l) fun t : Fin ((n + k) + l) ↦
      if t.val < n + k then apply u (zfNat t.val) else apply z (zfNat (t.val - (n + k))))
      (zfNat (padDropMap n k l i).val) =
    apply (zfFinSeq (n + l) fun t : Fin (n + l) ↦
      if t.val < n then
        apply (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u) (zfNat t.val)
      else apply z (zfNat (t.val - n))) (zfNat i.val)
  rw [tuple_apply (i := padDropMap n k l i), tuple_apply (i := i)]
  by_cases hi : i.val < n
  · have hlt : i.val < n + k := by omega
    simp only [padDropMap, hi, hlt, dite_true, ite_true]
    rw [apply_reindexTuple (Fin.castLE (Nat.le_add_right n k)) u ⟨i.val, hi⟩]
    rfl
  · have hge : ¬ i.val + k < n + k := by omega
    simp only [padDropMap, hi, hge, dite_false, ite_false]
    congr 2; omega

/-- Helper: `dropLast` on `zfNat (n + 1)` equals `reindexTuple (n + 1) n (Fin.castLE _)`. -/
private theorem dropLast_eq_reindex {V : Set ZFSet.{u}} [TransitiveModel V]
    {X : ZFSet.{u}} (hx : X ∈ V) {n : ℕ} {u : ZFSet.{u}}
    (hu : u ∈ tuples V X (zfNat (n + 1))) :
    dropLast n u = reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) u := by
  have huf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp hu
  have hdf : ZFSet.IsFunc (zfNat n) X (dropLast n u) := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((mem_tuples hx (zfNat_mem_omega n)).mp
        (dropLast_mem_tuples hx hu) |>.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hj, hy⟩
    · exact ((mem_tuples hx (zfNat_mem_omega n)).mp (dropLast_mem_tuples hx hu)).2 i hi
  refine func_ext hdf
    ((mem_tuples hx (zfNat_mem_omega n)).mp
      (reindexTuple_mem_tuples hx (Fin.castLE (Nat.le_add_right n 1)) hu)) fun idx hidx ↦ ?_
  obtain ⟨q, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple (Fin.castLE (Nat.le_add_right n 1)) u q]
  exact apply_dropLast huf (zfNat_mem_iff.mpr q.isLt)

/-- `B₀` belongs to every lifted guide `liftedGuide` whenever `x_n ∈ tuples W₀ X n`
and `B₀ ∈ positives W_n X (zfNat l)`. -/
theorem liftedGuide_top_mem {W₀ W_n : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W_n]
    {X B₀ r x_n : ZFSet.{u}} {l n : ℕ}
    (hx₀ : X ∈ W₀) (hB₀_sub : B₀ ⊆ tuples W₀ X (zfNat l))
    (hB₀_pos : B₀ ∈ positives W_n X (zfNat l))
    (L : BorelGuideLiftSeq W₀ X l B₀) (hr : r ∈ aleph1In W₀)
    (hx_n : x_n ∈ tuples W₀ X (zfNat n)) :
    B₀ ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n := by
  have hcl := borel_closed hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l)))
  have h0b : (∅ : ZFSet.{u}) ∈ borel W₀ X (zfNat (n + l)) := by
    have hsu := hcl.join ∅ (empty_mem W₀) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
      isCountableIn_empty
    have heq : ZFSet.sUnion (∅ : ZFSet.{u}) = ∅ := by ext z; simp
    rwa [heq] at hsu
  have hU_b : tuples W₀ X (zfNat (n + l)) ∈ borel W₀ X (zfNat (n + l)) := by
    have hc := hcl.compl ∅ h0b
    have heq : neg (tuples W₀ X (zfNat (n + l))) ∅ = tuples W₀ X (zfNat (n + l)) := by
      ext z; simp [neg]
    rwa [heq] at hc
  have hcov : ∀ z ∈ B₀, concatTuple n l x_n z ∈ tuples W₀ X (zfNat (n + l)) :=
    fun z hz ↦ concatTuple_mem_tuples hx₀ hx_n (hB₀_sub hz)
  exact mem_liftedGuide.mpr ⟨hB₀_pos, fun _ h ↦ h,
    tuples W₀ X (zfNat (n + l)), hU_b,
    fun z hz ↦ ⟨fun _ ↦ hcov z hz, fun _ ↦ hz⟩,
    L.top_mem_Φ r hr hU_b hx_n hcov⟩

/-- Binary intersection closure of `liftedGuide` (assuming `A₁ ∩ A₂` stays positive
in `W_n`). -/
theorem liftedGuide_inter_mem {W₀ W_n : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W_n]
    {X B₀ r x_n A₁ A₂ : ZFSet.{u}} {l n : ℕ}
    (hx₀ : X ∈ W₀) (L : BorelGuideLiftSeq W₀ X l B₀) (hr : r ∈ aleph1In W₀)
    (hx_n : x_n ∈ tuples W₀ X (zfNat n))
    (h₁ : A₁ ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n)
    (h₂ : A₂ ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n)
    (hpos : A₁ ∩ A₂ ∈ positives W_n X (zfNat l)) :
    A₁ ∩ A₂ ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n := by
  obtain ⟨-, hsub₁, R₁, hR₁, hiff₁, hm₁⟩ := mem_liftedGuide.mp h₁
  obtain ⟨-, -, R₂, hR₂, hiff₂, hm₂⟩ := mem_liftedGuide.mp h₂
  have hR₃ := borel_inter hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))) hR₁ hR₂
  exact mem_liftedGuide.mpr ⟨hpos, fun _ hz ↦ hsub₁ (ZFSet.mem_inter.mp hz).1,
    R₁ ∩ R₂, hR₃,
    fun z hz ↦ by
      rw [ZFSet.mem_inter, ZFSet.mem_inter, hiff₁ z hz, hiff₂ z hz],
    L.inter_mem_Φ r hr hR₁ hR₂ hR₃ hx_n hm₁ hm₂ fun _ _ h ↦ ZFSet.mem_inter.mpr h⟩

/-- Maximality (`IsBorelUltra.decide`) of `liftedGuide` for any `A ∈ positives W_n`
with `A ⊆ B₀` represented by a `W₀`-Borel code `R` at `x_n`. -/
theorem liftedGuide_decide {W₀ W_n : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W_n]
    {X B₀ r x_n A R : ZFSet.{u}} {l n : ℕ}
    (hx₀ : X ∈ W₀) (hB₀_sub : B₀ ⊆ tuples W₀ X (zfNat l))
    (L : BorelGuideLiftSeq W₀ X l B₀) (hr : r ∈ aleph1In W₀)
    (hx_n : x_n ∈ tuples W₀ X (zfNat n))
    (hA_pos : A ∈ positives W_n X (zfNat l)) (hAB : A ⊆ B₀)
    (hBA_pos : B₀ \ A ∈ positives W_n X (zfNat l))
    (hR : R ∈ borel W₀ X (zfNat (n + l)))
    (hiff : ∀ z ∈ B₀, z ∈ A ↔ concatTuple n l x_n z ∈ R) :
    A ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n ∨
    B₀ \ A ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n := by
  have hcl := borel_closed hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l)))
  have hRc : tuples W₀ X (zfNat (n + l)) \ R ∈ borel W₀ X (zfNat (n + l)) :=
    hcl.compl R hR
  have hcov : ∀ z ∈ B₀,
      concatTuple n l x_n z ∈ R ∨ concatTuple n l x_n z ∈ tuples W₀ X (zfNat (n + l)) \ R := by
    intro z hz
    by_cases hm : concatTuple n l x_n z ∈ R
    · exact .inl hm
    · exact .inr (ZFSet.mem_sdiff.mpr ⟨concatTuple_mem_tuples hx₀ hx_n (hB₀_sub hz), hm⟩)
  rcases L.decide_mem_Φ r hr hR hRc hx_n hcov with h1 | h2
  · exact .inl (mem_liftedGuide.mpr ⟨hA_pos, hAB, R, hR, hiff, h1⟩)
  · refine .inr (mem_liftedGuide.mpr ⟨hBA_pos, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1,
      tuples W₀ X (zfNat (n + l)) \ R, hRc, fun z hz ↦ ?_, h2⟩)
    rw [ZFSet.mem_sdiff, ZFSet.mem_sdiff, hiff z hz]
    exact ⟨fun ⟨_, h⟩ ↦ ⟨concatTuple_mem_tuples hx₀ hx_n (hB₀_sub hz), h⟩,
      fun ⟨_, h⟩ ↦ ⟨hz, h⟩⟩

/-- Coherence across right-padding `n → n + 1`: if `x_{n+1}` avoids the
non-positive disagreement set of `L.padRight_disagree_nonpos`, then
`liftedGuide ... n ⊆ liftedGuide ... (n + 1)` for EVERY `r ∈ aleph1In W₀`! -/
theorem liftedGuide_subset_succ {W₀ W_n W_s : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W_n] [TransitiveModel W_s]
    {X B₀ r x_n x_s A : ZFSet.{u}} {l n : ℕ}
    (hx₀ : X ∈ W₀) (hB₀_sub : B₀ ⊆ tuples W₀ X (zfNat l))
    (L : BorelGuideLiftSeq W₀ X l B₀) (hr : r ∈ aleph1In W₀)
    (hx_s : x_s ∈ tuples W₀ X (zfNat (n + 1)))
    (hdrop : dropLast n x_s = x_n)
    (hA_s : A ∈ positives W_s X (zfNat l))
    (hmem : A ∈ liftedGuide W₀ W_n X B₀ L.Φ_tab r x_n l n)
    (havoids : ∀ S : ZFSet.{u}, S ⊆ tuples W₀ X (zfNat (n + 1)) →
      ¬ Positive W₀ X (zfNat (n + 1)) S → x_s ∉ S) :
    A ∈ liftedGuide W₀ W_s X B₀ L.Φ_tab r x_s l (n + 1) := by
  obtain ⟨-, hAB, R₁, hR₁, hiff₁, hm₁⟩ := mem_liftedGuide.mp hmem
  let R₂ := ZFSet.sep (fun t ↦
      reindexTuple ((n + 1) + l) (n + l) (padDropMap n 1 l) t ∈ R₁)
    (tuples W₀ X (zfNat ((n + 1) + l)))
  have hR₂ : R₂ ∈ borel W₀ X (zfNat ((n + 1) + l)) :=
    borel_reindex hx₀ (padDropMap n 1 l) hR₁
  have hagree : ∀ u ∈ tuples W₀ X (zfNat (n + 1)), ∀ z ∈ B₀,
      concatTuple n l (reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) u) z ∈ R₁ ↔
      concatTuple (n + 1) l u z ∈ R₂ := fun u hu z hz ↦ by
    simp only [R₂, ZFSet.mem_sep]
    rw [reindex_padDrop_concat hx₀ hu (hB₀_sub hz)]
    exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx₀ hu (hB₀_sub hz), h⟩, And.right⟩
  have hdis := L.padRight_disagree_nonpos r hr hR₁ hR₂ hagree
  have hnot := havoids _ ZFSet.sep_subset hdis
  have hdrop_eq : reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) x_s = x_n := by
    rw [← dropLast_eq_reindex hx₀ hx_s, hdrop]
  have hm₂ : x_s ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat (n + 1)))) R₂ := by
    by_contra hno
    exact hnot (ZFSet.mem_sep.mpr ⟨hx_s, fun hiff ↦ hno (hiff.mp (hdrop_eq.symm ▸ hm₁))⟩)
  refine mem_liftedGuide.mpr ⟨hA_s, hAB, R₂, hR₂, fun z hz ↦ ?_, hm₂⟩
  rw [hiff₁ z hz, ← hdrop_eq, hagree x_s hx_s z hz]

/-- Representation independence over any `W₀`-Borel agreement set `U`
containing `x_n`, assuming `x_n` avoids non-positive subsets of `tuples W₀ X n`. -/
theorem liftedGuide_indep_on_set {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X B₀ r x_n R₁ R₂ U : ZFSet.{u}} {l n : ℕ}
    (hx₀ : X ∈ W₀) (L : BorelGuideLiftSeq W₀ X l B₀) (hr : r ∈ aleph1In W₀)
    (hR₁ : R₁ ∈ borel W₀ X (zfNat (n + l)))
    (hR₂ : R₂ ∈ borel W₀ X (zfNat (n + l)))
    (hU : U ⊆ tuples W₀ X (zfNat n))
    (hxU : x_n ∈ U)
    (hagree : ∀ u ∈ U, ∀ z ∈ B₀, concatTuple n l u z ∈ R₁ ↔ concatTuple n l u z ∈ R₂)
    (havoids : ∀ S : ZFSet.{u}, S ⊆ tuples W₀ X (zfNat n) →
      ¬ Positive W₀ X (zfNat n) S → x_n ∉ S) :
    x_n ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₁ ↔
    x_n ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₂ := by
  have hid : ∀ u ∈ U, reindexTuple n n id u = u := fun u hu ↦
    func_ext ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (reindexTuple_mem_tuples hx₀ id (hU hu)))
      ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (hU hu)) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx; exact apply_reindexTuple id u q
  have hdis := L.disagree_nonpos r hr (N := n) (m₁ := n) (m₂ := n) id id hR₁ hR₂ hU
    fun u hu z hz ↦ by
      rw [hid u hu]; exact hagree u hu z hz
  have hnot := havoids _ (fun _ hz ↦ hU (ZFSet.mem_sep.mp hz).1) hdis
  by_contra hne
  exact hnot (ZFSet.mem_sep.mpr ⟨hxU, by rwa [hid x_n hxU]⟩)

end TopologyByExample.Forcing.CaptureWideModels
