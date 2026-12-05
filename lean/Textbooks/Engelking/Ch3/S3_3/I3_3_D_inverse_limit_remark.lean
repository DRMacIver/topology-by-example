import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_3
import Engelking.Ch3.S3_3.I3_3_13
open Set Topology
namespace Engelking

universe u

/-- The index of the last coordinate of `Fin i`, for a positive integer `i`. -/
private def lastIdx (i : ℕ+) : Fin (i : ℕ) := ⟨(i : ℕ) - 1, by have := i.pos; omega⟩

/-- Restriction of a point of `Fin σ → ULift ℕ` to the first `ρ` coordinates (for `ρ ≤ σ`). -/
private def restrictFin (σ ρ : ℕ+) (x : Fin (σ : ℕ) → ULift.{u} ℕ) : Fin (ρ : ℕ) → ULift.{u} ℕ :=
  if h : ρ ≤ σ then fun k => x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩
  else fun _ => ULift.up 0

private theorem restrictFin_apply {σ ρ : ℕ+} (h : ρ ≤ σ) (x : Fin (σ : ℕ) → ULift.{u} ℕ)
    (k : Fin (ρ : ℕ)) :
    restrictFin σ ρ x k = x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩ := by
  unfold restrictFin
  simp only [h, dite_true]

/-- The inverse sequence `i ↦ ∏_{j ≤ i} ℕ` (as `Fin i → ℕ`) with restriction maps. -/
private def invSys : InverseSequence (fun i : ℕ+ => Fin (i : ℕ) → ULift.{u} ℕ) where
  bond := restrictFin
  continuous_bond := fun σ ρ h => by
    have : restrictFin σ ρ = fun x k => x ⟨k.1, lt_of_lt_of_le k.2 ((PNat.coe_le_coe ρ σ).2 h)⟩ := by
      funext x k
      exact restrictFin_apply h x k
    rw [this]
    exact continuous_pi fun k => continuous_apply _
  bond_comp := fun σ ρ τ hτρ hρσ => by
    funext x
    funext k
    simp only [Function.comp_apply, restrictFin_apply (hτρ.trans hρσ), restrictFin_apply hτρ,
      restrictFin_apply hρσ]
  bond_self := fun σ => by
    funext x
    funext k
    simp only [restrictFin_apply le_rfl x k]
    rfl
  directed := pnat_directed

/-- The homeomorphism between the limit of `invSys` and the product `∏_{s} ℕ`, sending a thread to
its last coordinates. -/
private def limitHomeo :
    (invSys.{u}).Limit ≃ₜ (∀ _s : ULift.{u} ℕ+, ULift.{u} ℕ) where
  toFun x := fun s => x.1 s.down (lastIdx s.down)
  invFun y := ⟨fun i k => y (ULift.up (⟨k.1 + 1, Nat.succ_pos _⟩ : ℕ+)), fun σ ρ h => by
    funext k
    simp only [invSys]
    rw [restrictFin_apply h]⟩
  left_inv x := by
    apply Subtype.ext
    funext i k
    have h1 : (⟨k.1 + 1, Nat.succ_pos _⟩ : ℕ+) ≤ i := Nat.succ_le_of_lt k.2
    have h2 : restrictFin i ⟨k.1 + 1, Nat.succ_pos _⟩ (x.1 i) ⟨k.1, Nat.lt_succ_self _⟩ =
        x.1 ⟨k.1 + 1, Nat.succ_pos _⟩ ⟨k.1, Nat.lt_succ_self _⟩ :=
      congrFun (x.2 i _ h1) _
    rw [restrictFin_apply h1] at h2
    have h3 : lastIdx ⟨k.1 + 1, Nat.succ_pos _⟩ = ⟨k.1, Nat.lt_succ_self _⟩ :=
      Fin.ext (by simp [lastIdx])
    show x.1 _ (lastIdx _) = x.1 i k
    rw [h3]
    exact h2.symm
  right_inv y := by
    funext s
    have h : ULift.up ((⟨((lastIdx s.down : Fin _) : ℕ) + 1, Nat.succ_pos _⟩ : ℕ+)) = s := by
      apply ULift.ext
      apply PNat.eq
      show ((s.down : ℕ) - 1) + 1 = (s.down : ℕ)
      have := s.down.pos
      omega
    exact congrArg y h
  continuous_toFun :=
    continuous_pi fun s =>
      (continuous_apply (lastIdx s.down)).comp ((continuous_apply s.down).comp continuous_subtype_val)
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun i => continuous_pi fun k => continuous_apply _) _

/-- `ULift ℕ` is non-compact, being homeomorphic to `ℕ`. -/
private instance : NoncompactSpace (ULift.{u} ℕ) :=
  Homeomorph.ulift.symm.isClosedEmbedding.noncompactSpace

/-- The product `∏_{s} ℕ` over an index set of universe `u` is not locally compact: it is a
product of infinitely many non-compact spaces (Engelking 3.3.13). -/
private theorem not_isLocallyCompactSpace_pi :
    ¬ IsLocallyCompactSpace (∀ _s : ULift.{u} ℕ+, ULift.{u} ℕ) := by
  intro h
  obtain ⟨_, S₀, hfin, hc⟩ :=
    (isLocallyCompactSpace_pi_iff (fun _ => ⟨ULift.up 0⟩)).1 h
  obtain ⟨s, hs⟩ := (hfin.infinite_compl).nonempty
  have hcs : CompactSpace (ULift.{u} ℕ) := (isCompactSpace_iff.1 (hc s hs)).2
  exact (not_compactSpace_iff.2 inferInstance) hcs

/-- The limit of `invSys` is not locally compact. -/
private theorem not_isLocallyCompactSpace_limit : ¬ IsLocallyCompactSpace (invSys.{u}).Limit := by
  intro h
  have h1 : LocallyCompactSpace (invSys.{u}).Limit := isLocallyCompactSpace_iff_locallyCompactSpace.1 h
  have h2 : LocallyCompactSpace (∀ s : ULift.{u} ℕ+, ULift.{u} ℕ) :=
    (Homeomorph.locallyCompactSpace_iff limitHomeo).1 h1
  exact not_isLocallyCompactSpace_pi (isLocallyCompactSpace_iff_locallyCompactSpace.2 h2)

/-- Engelking 3.3.D.inverse-limit-remark. The limit of an inverse sequence of locally compact spaces
need not be locally compact: there is an inverse sequence `S` (indexed by `ℕ+`) of locally compact
spaces whose limit `lim S` is not locally compact. Stated with the glossary's `InverseSequence`,
`InverseSystem.Limit` and `IsLocallyCompactSpace`. -/
theorem exists_inverseSequence_locallyCompact_limit_not_locallyCompact :
    ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : Engelking.InverseSequence X),
      (∀ i, Engelking.IsLocallyCompactSpace (X i)) ∧
        ¬ Engelking.IsLocallyCompactSpace S.Limit :=
  ⟨fun i => Fin (i : ℕ) → ULift.{u} ℕ, fun _ => inferInstance, invSys,
    fun _ => isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance,
    not_isLocallyCompactSpace_limit⟩

end Engelking
