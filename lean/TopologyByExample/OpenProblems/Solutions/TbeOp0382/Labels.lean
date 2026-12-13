/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Compact spaces of edge labels

An edge takes values in the one-point compactification of the discrete naturals. Any
triangle must have at least one edge reaching its prescribed threshold. Finite patterns
are combined by assigning infinity on cross edges. This gives the countable chain
condition, and no particular edge is forced to take the value infinity on an open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Filter Set Topology Cardinal OpenProblems
open scoped OnePoint

/-- Finite labels strictly below a threshold. -/
def low (m : ℕ) : Set (OnePoint ℕ) := OnePoint.some '' Iio m

variable {W : Type}

/-- Labels on ordered pairs satisfying the triangle condition. -/
def allowed (c : W → W → W → ℕ) : Set (W × W → OnePoint ℕ) :=
  {x | ∀ i j k, ¬ (x (i, j) ∈ low (c i j k) ∧ x (i, k) ∈ low (c i j k) ∧
    x (j, k) ∈ low (c i j k))}

variable {c : W → W → W → ℕ}

instance : Nonempty (allowed c) :=
  ⟨⟨fun _ => ∞, fun _ _ _ h => OnePoint.infty_notMem_image_coe h.1⟩⟩

instance : CompactSpace (allowed c) := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  have hopen (e : W × W) (m : ℕ) : IsOpen {x : W × W → OnePoint ℕ | x e ∈ low m} :=
    (OnePoint.isOpen_image_coe.mpr (isOpen_discrete (Iio m))).preimage (continuous_apply e)
  let bad (i j k : W) := {x : W × W → OnePoint ℕ | x (i,j) ∈ low (c i j k) ∧
    x (i,k) ∈ low (c i j k) ∧ x (j,k) ∈ low (c i j k)}
  have h : allowed c = ⋂ i, ⋂ j, ⋂ k, (bad i j k)ᶜ := by
    ext x
    simp only [allowed, bad, mem_ofPred_eq, mem_iInter, mem_compl_iff]
  rw [h]
  exact isClosed_iInter fun i => isClosed_iInter fun j => isClosed_iInter fun k =>
    ((hopen (i,j) _).inter ((hopen (i,k) _).inter (hopen (j,k) _))).isClosed_compl

/-- Every open neighborhood is guaranteed by agreement on a finite vertex set.
Otherwise counterexamples would converge pointwise to the given point. -/
private theorem support {O : Set (W × W → OnePoint ℕ)} (hO : IsOpen O)
    {x : W × W → OnePoint ℕ} (hx : x ∈ O) :
    ∃ S : Set W, S.Finite ∧ ∀ y : W × W → OnePoint ℕ,
      (∀ i ∈ S, ∀ j ∈ S, y (i, j) = x (i, j)) → y ∈ O := by
  classical
  by_contra! h
  choose y hy hbad using fun s : Finset W => h s s.finite_toSet
  have ht : Tendsto y atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    rintro ⟨i, j⟩
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_ge_atTop ({i,j} : Finset W)] with s hs
    exact hy s i (hs (by simp)) j (hs (by simp))
  obtain ⟨s, hs⟩ := (ht.eventually (hO.eventually_mem hx)).exists
  exact hbad s hs

/-- Every coordinate can be made finite within a given nonempty open set. -/
theorem finite_label {O : Set (allowed c)} (hO : IsOpen O) {x : allowed c} (hx : x ∈ O)
    (e : W × W) : ∃ y ∈ O, y.val e ≠ ∞ := by
  classical
  obtain ⟨P, hP, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨A, hA, ha⟩ := support hP (show x.val ∈ P from hx)
  let S := insert e.1 (insert e.2 A)
  have hS : S.Finite := (hA.insert _).insert _
  let z (p : W × W) : OnePoint ℕ :=
    if p.1 ∈ S ∧ p.2 ∈ S then x.val p else ∞
  have hz : z ∈ P := by
    apply ha
    intro i hi j hj
    exact ite_eq_left ⟨by simp [S, hi], by simp [S, hj]⟩
  let y (n : ℕ) (p : W × W) : OnePoint ℕ :=
    if p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞ then ↑n else z p
  have ht : Tendsto y atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro p
    by_cases h : p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞
    · simp only [y, z, h.1, h.2.1, h.2.2, and_self, ite_true]
      rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    · simp only [y, ite_eq_right h]
      exact tendsto_const_nhds
  have hc : ∀ᶠ n in atTop, ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, c i j k ≤ n :=
    hS.eventually_all.mpr fun i _ => hS.eventually_all.mpr fun j _ =>
      hS.eventually_all.mpr fun k _ => eventually_ge_atTop (c i j k)
  obtain ⟨n, hn, hmem⟩ := (hc.and (ht.eventually (hP.eventually_mem hz))).exists
  have hlow {p : W × W} {m : ℕ} (h : y n p ∈ low m) :
      p.1 ∈ S ∧ p.2 ∈ S ∧ (m ≤ n → x.val p ∈ low m) := by
    by_cases hp : p.1 ∈ S ∧ p.2 ∈ S
    · refine ⟨hp.1, hp.2, fun hm => ?_⟩
      by_cases hinf : x.val p = ∞
      · simp only [y, ite_eq_left (show p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞ from
          ⟨hp.1, hp.2, hinf⟩)] at h
        obtain ⟨r, hr, heq⟩ := h
        exact False.elim (hm.not_gt (OnePoint.coe_injective heq ▸ (show r < m from hr)))
      · simpa only [y, hinf, and_false, ite_false, z, ite_eq_left hp] using h
    · have heq : y n p = ∞ := by
        simp only [y, z, ite_eq_right hp, ite_eq_right (show ¬ (p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞)
          from fun h => hp ⟨h.1, h.2.1⟩)]
      rw [heq] at h
      exact False.elim (OnePoint.infty_notMem_image_coe h)
  have hy : y n ∈ allowed c := by
    intro i j k h
    obtain ⟨hi, hj, hij⟩ := hlow h.1
    obtain ⟨_, hk, hik⟩ := hlow h.2.1
    have hle := hn i hi j hj k hk
    exact x.property i j k ⟨hij hle, hik hle, (hlow h.2.2).2.2 hle⟩
  refine ⟨⟨y n, hy⟩, hmem, ?_⟩
  change y n e ≠ ∞
  by_cases he : x.val e = ∞ <;> simp [S, y, z, he]

/-- Amalgamate two records agreeing on their common vertices. Any triple supported
edge-by-edge by the two records lies wholly in one of them. -/
private theorem merge (A B : Set W) (x y : allowed c)
    (h : ∀ i ∈ A ∩ B, ∀ j ∈ A ∩ B, x.val (i, j) = y.val (i, j)) :
    ∃ z : allowed c, (∀ i ∈ A, ∀ j ∈ A, z.val (i, j) = x.val (i, j)) ∧
      (∀ i ∈ B, ∀ j ∈ B, z.val (i, j) = y.val (i, j)) := by
  classical
  let z (e : W × W) :=
    if e.1 ∈ A ∧ e.2 ∈ A then x.val e else
    if e.1 ∈ B ∧ e.2 ∈ B then y.val e else ∞
  have ha (i) (hi : i ∈ A) (j) (hj : j ∈ A) : z (i, j) = x.val (i, j) :=
    ite_eq_left ⟨hi, hj⟩
  have hb (i) (hi : i ∈ B) (j) (hj : j ∈ B) : z (i, j) = y.val (i, j) := by
    by_cases hp : i ∈ A ∧ j ∈ A
    · exact (ha i hp.1 j hp.2).trans (h i ⟨hp.1, hi⟩ j ⟨hp.2, hj⟩)
    · simp only [z, ite_eq_right hp, ite_eq_left (And.intro hi hj)]
  have hc {i j : W} {m : ℕ} (hl : z (i,j) ∈ low m) :
      (i ∈ A ∧ j ∈ A) ∨ (i ∈ B ∧ j ∈ B) := by
    by_contra! hn
    have he : z (i,j) = ∞ := by
      simp only [z, ite_eq_right (not_and.mpr hn.1), ite_eq_right (not_and.mpr hn.2)]
    rw [he] at hl
    exact OnePoint.infty_notMem_image_coe hl
  refine ⟨⟨z, ?_⟩, ha, hb⟩
  intro i j k hl
  have ht : (i ∈ A ∧ j ∈ A ∧ k ∈ A) ∨ (i ∈ B ∧ j ∈ B ∧ k ∈ B) := by
    have h₁ := hc hl.1
    have h₂ := hc hl.2.1
    have h₃ := hc hl.2.2
    tauto
  rcases ht with ⟨hi, hj, hk⟩ | ⟨hi, hj, hk⟩
  · rw [ha i hi j hj, ha i hi k hk, ha j hj k hk] at hl
    exact x.property i j k hl
  · rw [hb i hi j hj, hb i hi k hk, hb j hj k hk] at hl
    exact y.property i j k hl

/-- Add the family index as a tag to handle repeated supports before using the
Δ-system lemma. The level and all root labels, including infinity, form a countable
set of records. -/
private theorem compatible {I : Type} (hI : ¬ Countable I) (n : I → ℕ)
    (x : I → allowed c) (S : I → Set W) (hS : ∀ i, (S i).Finite) :
    ∃ i j, i ≠ j ∧ n i = n j ∧
      ∀ a ∈ S i ∩ S j, ∀ b ∈ S i ∩ S j, (x i).val (a, b) = (x j).val (a, b) := by
  classical
  let T (i : I) : Set (W ⊕ I) := insert (.inr i) (Sum.inl '' S i)
  have hT : Function.Injective T := by
    intro i j hij
    have hm : Sum.inr i ∈ T j := hij ▸ (mem_insert _ _ : Sum.inr i ∈ T i)
    simpa [T] using hm
  have hlarge : ¬(range T).Countable := by
    intro h
    have : Countable (range T) := h.to_subtype
    exact hI (hT.codRestrict (fun i => mem_range_self i)).countable
  have hfin : ∀ t ∈ range T, t.Finite := by
    rintro _ ⟨i, rfl⟩
    exact ((hS i).image _).insert _
  obtain ⟨C, hC, hunc, R, hR, hpair⟩ :=
    SetTheory.exists_uncountable_delta_system (range T) hfin hlarge
  choose u hu using fun t : C => hC t.property
  let D : Set W := Sum.inl ⁻¹' R
  have : Finite D := (hR.preimage Sum.inl_injective.injOn).to_subtype
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  let f (t : C) := (n (u t), fun a b : D => (x (u t)).val (a.val, b.val))
  have hbad : ¬ Function.Injective f :=
    fun hinj => hunc (countable_coe_iff.mp hinj.countable)
  unfold Function.Injective at hbad
  push Not at hbad
  obtain ⟨s, t, heq, hne⟩ := hbad
  have hp : T (u s) ∩ T (u t) = R := by
    rw [hu s, hu t]
    exact hpair _ s.property _ t.property (fun he => hne (Subtype.ext he))
  have hsub : S (u s) ∩ S (u t) ⊆ D := by
    intro a ha
    change Sum.inl a ∈ R
    rw [← hp]
    exact ⟨mem_insert_of_mem _ (mem_image_of_mem _ ha.1),
      mem_insert_of_mem _ (mem_image_of_mem _ ha.2)⟩
  refine ⟨u s, u t, fun he => hne (Subtype.ext ?_), congrArg Prod.fst heq, ?_⟩
  · rw [← hu s, ← hu t, he]
  · intro a ha b hb
    exact congrFun (congrFun (congrArg Prod.snd heq) ⟨a, hsub ha⟩) ⟨b, hsub hb⟩

/-- Countable cellularity of the sum of countably many copies of the label space. -/
theorem cellularity (c : W → W → W → ℕ) : topCellularity (ℕ × allowed c) ≤ ℵ₀ := by
  classical
  apply csSup_le'
  rintro _ ⟨F, hF, hdisj, rfl⟩
  apply mk_le_aleph0_iff.mpr
  by_contra h
  have hpoint (U : F) : ∃ n x, (n, x) ∈ U.val := by
    obtain ⟨⟨n,x⟩, hx⟩ := (hF _ U.property).2
    exact ⟨n, x, hx⟩
  choose n x hx using hpoint
  have hs (U : F) : ∃ S : Set W, S.Finite ∧ ∀ y : allowed c,
      (∀ i ∈ S, ∀ j ∈ S, y.val (i,j) = (x U).val (i,j)) → (n U, y) ∈ U.val := by
    have ho : IsOpen {y : allowed c | (n U, y) ∈ U.val} :=
      (hF _ U.property).1.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨O, hO, heq⟩ := isOpen_induced_iff.mp ho
    have hm : x U ∈ Subtype.val ⁻¹' O := by rw [heq]; exact hx U
    obtain ⟨S, hS, h⟩ := support hO (show (x U).val ∈ O from hm)
    refine ⟨S, hS, fun y hy => ?_⟩
    have hy' : y ∈ Subtype.val ⁻¹' O := h y.val hy
    rw [heq] at hy'
    exact hy'
  choose S hS hs' using hs
  obtain ⟨U, V, hne, hn, hroot⟩ := compatible h n x S hS
  obtain ⟨z, hz, hz'⟩ := merge (S U) (S V) (x U) (x V) hroot
  apply hne
  apply Subtype.ext
  apply pairwiseDisjoint_iff.mp hdisj U.property V.property
  exact ⟨(n U, z), hs' U z hz, by rw [hn]; exact hs' V z hz'⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382
