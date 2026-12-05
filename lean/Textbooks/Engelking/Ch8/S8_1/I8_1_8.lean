import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-! Helpers. The entourages `{(x,y) : |x - y| < ε}` of the unit interval are open, contain the
diagonal, and (by compactness of the diagonal) every open set containing the diagonal contains one
of them. -/

/-- The entourage `{(x,y) : |x - y| < ε}` of the unit interval. -/
private def distBall (ε : ℝ) : Set (unitInterval × unitInterval) :=
  {p | dist p.1 p.2 < ε}

private lemma isOpen_distBall (ε : ℝ) : IsOpen (distBall ε) :=
  isOpen_lt (continuous_fst.dist continuous_snd) continuous_const

private lemma isDiag_distBall {ε : ℝ} (hε : 0 < ε) : IsDiagEntourage (distBall ε) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have h : p.1 = p.2 := hp
    show dist p.1 p.2 < ε
    rw [h, dist_self]
    exact hε
  · ext p
    show dist p.2 p.1 < ε ↔ dist p.1 p.2 < ε
    rw [dist_comm]

private lemma distBall_mem {ε : ℝ} (hε : 0 < ε) : distBall ε ∈ unitIntervalUniformity :=
  ⟨isDiag_distBall hε, distBall ε, isOpen_distBall ε, (isDiag_distBall hε).1, subset_rfl⟩

/-- Every open set containing the diagonal contains some `distBall ε`. -/
private lemma exists_distBall_subset {O : Set (unitInterval × unitInterval)} (hO : IsOpen O)
    (hΔ : (SetRel.id : Set (unitInterval × unitInterval)) ⊆ O) :
    ∃ ε : ℝ, 0 < ε ∧ distBall ε ⊆ O := by
  have hcl : IsClosed (SetRel.id : Set (unitInterval × unitInterval)) := isClosed_diagonal
  obtain ⟨δ, hδ, hsub⟩ := hcl.isCompact.exists_thickening_subset_open hO hΔ
  refine ⟨δ, hδ, fun p hp => hsub ?_⟩
  have hp' : dist p.1 p.2 < δ := hp
  rw [Metric.mem_thickening_iff]
  refine ⟨(p.1, p.1), rfl, ?_⟩
  rw [Prod.dist_eq, dist_self, max_lt_iff]
  exact ⟨hδ, by rw [dist_comm]; exact hp'⟩

/-- Each member `V` of the uniformity has some `W` in it with `W + W ⊆ V`. -/
private lemma comp_mem_unitInterval (V : Set (unitInterval × unitInterval))
    (hV : V ∈ unitIntervalUniformity) :
    ∃ W ∈ unitIntervalUniformity, SetRel.comp W W ⊆ V := by
  obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
  obtain ⟨ε, hε, hsub⟩ := exists_distBall_subset hO hΔO
  refine ⟨distBall (ε / 2), distBall_mem (half_pos hε), ?_⟩
  rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
  apply hOV
  apply hsub
  have h1 : dist a b < ε / 2 := hab
  have h2 : dist b c < ε / 2 := hbc
  show dist a c < ε
  linarith [dist_triangle a b c]

/-- The diagonal of the unit interval is not open in `I × I`. -/
private lemma diagonal_not_open :
    ¬ IsOpen (SetRel.id : Set (unitInterval × unitInterval)) := by
  intro hO
  have hf : Continuous (fun t : unitInterval => (t, (0 : unitInterval))) :=
    continuous_id.prodMk continuous_const
  have hpre := hf.isOpen_preimage _ hO
  have heq : (fun t : unitInterval => (t, (0 : unitInterval))) ⁻¹'
      (SetRel.id : Set (unitInterval × unitInterval)) = {0} := by
    ext t
    exact Iff.rfl
  rw [heq] at hpre
  rcases isClopen_iff.mp ⟨isClosed_singleton, hpre⟩ with h | h
  · have h0 : (0 : unitInterval) ∈ ({0} : Set unitInterval) := rfl
    rw [h] at h0
    exact h0
  · have h1 : (1 : unitInterval) ∈ ({0} : Set unitInterval) := by
      rw [h]
      trivial
    exact one_ne_zero (show (1 : unitInterval) = 0 from h1)

/-- Every member of the uniformity contains a point off the diagonal, at positive distance. -/
private lemma exists_pos_dist_of_mem {W : Set (unitInterval × unitInterval)}
    (hW : W ∈ unitIntervalUniformity) : ∃ p ∈ W, 0 < dist p.1 p.2 := by
  by_contra h
  have h' : ∀ p ∈ W, dist p.1 p.2 ≤ 0 := fun p hp => not_lt.mp (fun hc => h ⟨p, hp, hc⟩)
  apply diagonal_not_open
  obtain ⟨-, O, hO, hΔO, hOW⟩ := hW
  have hWΔ : W ⊆ SetRel.id := fun p hp => (dist_le_zero.mp (h' p hp) : p.1 = p.2)
  have hEq : O = SetRel.id := Subset.antisymm (hOW.trans hWΔ) hΔO
  rw [← hEq]
  exact hO

/-- Engelking 8.1.8. The entourages of the diagonal of `I × I` (for `I = [0,1]`) that contain an open
subset of `I × I` containing the diagonal form a uniformity on `I`. -/
theorem isUniformity_unitIntervalUniformity : IsUniformity unitIntervalUniformity := by
  refine ⟨⟨distBall 1, distBall_mem one_pos⟩, fun V hV => ?_, ?_, ?_, fun V hV => ?_, ?_⟩
  · obtain ⟨h, -⟩ := hV
    exact h
  · rintro V ⟨-, O, hO, hΔO, hOV⟩ W hW hVW
    exact ⟨hW, O, hO, hΔO, hOV.trans hVW⟩
  · rintro V₁ ⟨h₁, O₁, hO₁, hΔ₁, hOV₁⟩ V₂ ⟨h₂, O₂, hO₂, hΔ₂, hOV₂⟩
    exact ⟨h₁.inter h₂, O₁ ∩ O₂, hO₁.inter hO₂, subset_inter hΔ₁ hΔ₂,
      inter_subset_inter hOV₁ hOV₂⟩
  · exact comp_mem_unitInterval V hV
  · apply Subset.antisymm
    · intro p hp
      by_contra hne
      have hpos : 0 < dist p.1 p.2 := dist_pos.2 hne
      have hmem := hp (distBall (dist p.1 p.2)) (distBall_mem hpos)
      have h2 : dist p.1 p.2 < dist p.1 p.2 := hmem
      exact lt_irrefl _ h2
    · intro p hp V hV
      exact hV.1.1 hp

/-- Any finitely many members of the uniformity are avoided by some member of the uniformity. -/
private lemma exists_not_subset_finite (F : Set (Set (unitInterval × unitInterval)))
    (hF : F.Finite) :
    F ⊆ unitIntervalUniformity → ∃ V ∈ unitIntervalUniformity, ∀ W ∈ F, ¬ W ⊆ V := by
  induction F, hF using Set.Finite.induction_on with
  | empty =>
    intro _
    exact ⟨distBall 1, distBall_mem one_pos, fun W hW => by simp at hW⟩
  | @insert a s ha hs ih =>
    intro hsub
    obtain ⟨V₀, hV₀, hV₀s⟩ := ih (fun W hW => hsub (mem_insert_of_mem a hW))
    obtain ⟨p, hpa, hp⟩ := exists_pos_dist_of_mem (hsub (mem_insert a s))
    have hV₁ : distBall (dist p.1 p.2) ∈ unitIntervalUniformity := distBall_mem hp
    refine ⟨V₀ ∩ distBall (dist p.1 p.2),
      isUniformity_unitIntervalUniformity.inter V₀ hV₀ _ hV₁, ?_⟩
    intro W' hW' hsub'
    rcases hW' with h | h
    · have hpW : p ∈ W' := by rw [h]; exact hpa
      have h2 : p ∈ V₀ ∩ distBall (dist p.1 p.2) := hsub' hpW
      have h3 : dist p.1 p.2 < dist p.1 p.2 := h2.2
      exact lt_irrefl _ h3
    · exact hV₀s W' h (fun q hq => (hsub' hq).1)

/-- Every base of the uniformity is infinite. -/
private lemma infinite_of_isBase {B : Set (Set (unitInterval × unitInterval))}
    (hB : IsBaseForUniformity unitIntervalUniformity B) : B.Infinite := by
  intro hfin
  obtain ⟨V, hV, hnot⟩ := exists_not_subset_finite B hfin hB.1
  obtain ⟨W, hW, hWV⟩ := hB.2 V hV
  exact hnot W hW hWV

/-- The entourages `{(x,y) : |x - y| < 1/(n+1)}`. -/
private noncomputable def diagSeq (n : ℕ) : Set (unitInterval × unitInterval) :=
  distBall (1 / ((n : ℝ) + 1))

/-- The entourages `diagSeq n` form a base of the uniformity. -/
private lemma diagSeq_base :
    IsBaseForUniformity unitIntervalUniformity (Set.range diagSeq) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact distBall_mem (by positivity)
  · intro V hV
    obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
    obtain ⟨ε, hε, hsub⟩ := exists_distBall_subset hO hΔO
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨diagSeq n, ⟨n, rfl⟩, ?_⟩
    intro p hp
    have h1 : dist p.1 p.2 < 1 / ((n : ℝ) + 1) := hp
    exact hOV (hsub (lt_trans h1 hn))

/-- Engelking 8.1.8. The uniformity on `I = [0,1]` described in the example induces the natural
topology of the unit interval. -/
theorem inducedBy_unitIntervalUniformity :
    InducedBy unitIntervalUniformity (inferInstance : TopologicalSpace unitInterval) := by
  intro G
  constructor
  · intro hG x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hG x hx
    refine ⟨distBall ε, distBall_mem hε, ?_⟩
    intro y hy
    apply hball
    have h : dist x y < ε := hy
    rw [Metric.mem_ball, dist_comm]
    exact h
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hV, hball⟩ := h x hx
    obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
    have hxx : (x, x) ∈ (SetRel.id : Set (unitInterval × unitInterval)) := rfl
    obtain ⟨u, v, -, hv, hxu, hxv, huv⟩ := isOpen_prod_iff.mp hO x x (hΔO hxx)
    refine ⟨v, fun y hy => hball ?_, hv, hxv⟩
    exact hOV (huv (show (x, y) ∈ u ×ˢ v from ⟨hxu, hy⟩))

/-- Engelking 8.1.8. The weight of the uniformity on `I = [0,1]` described in the example is `ℵ₀`. -/
theorem uniformityWeight_unitIntervalUniformity :
    uniformityWeight unitIntervalUniformity = Cardinal.aleph0 := by
  unfold uniformityWeight
  apply le_antisymm
  · apply csInf_le'
    refine ⟨Set.range diagSeq, diagSeq_base, ?_⟩
    have hcount : Cardinal.mk (Set.range diagSeq) ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.mpr (Set.countable_range diagSeq).to_subtype
    have hinf : Cardinal.aleph0 ≤ Cardinal.mk (Set.range diagSeq) :=
      Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (infinite_of_isBase diagSeq_base))
    exact le_antisymm hinf hcount
  · apply le_csInf
    · exact ⟨_, Set.range diagSeq, diagSeq_base, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (infinite_of_isBase hB))

end Engelking
