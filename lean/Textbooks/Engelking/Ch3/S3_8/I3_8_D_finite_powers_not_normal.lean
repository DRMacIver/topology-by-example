import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_8.I3_8_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.finite-powers-not-normal (cited to the historical notes, not proved here). There is a
space `X` all of whose finite powers `X^n` (`n ≥ 1`) are Lindelöf spaces, while the countable power
`X^ℵ₀`, realised as `ℕ → X`, is not normal. -/
def Cited.exists_finite_powers_lindelof_countable_power_not_normal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    (∀ n : ℕ, 0 < n → IsLindelofSpace (Fin n → X)) ∧ ¬ IsNormalSpace (ℕ → X)

/-- Engelking 3.8.D.finite-powers-not-normal (cited from Problem 5.5.4(c), not proved here). The limit of
an inverse sequence of Lindelöf spaces need not be a Lindelöf space. -/
def Cited.exists_inverse_sequence_lindelof_limit_not_lindelof : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsLindelofSpace (X i)) → IsLindelofSpace S.Limit

/-- The inverse sequence of finite powers `X^1 ← X^2 ← ⋯`: the bonding map keeps the first `ρ`
coordinates (indices are read modulo `σ`, which does nothing below `ρ ≤ σ`). -/
private def finPowSystem (X : Type u) [TopologicalSpace X] :
    InverseSystem ℕ+ (fun i : ℕ+ => Fin (i : ℕ) → X) where
  bond σ ρ x := fun k : Fin (ρ : ℕ) => x ⟨(k : ℕ) % (σ : ℕ), Nat.mod_lt _ σ.pos⟩
  continuous_bond _ _ _ := continuous_pi fun _ => continuous_apply _
  bond_comp σ ρ τ hτρ hρσ := by
    funext x
    funext k
    have hk : (k : ℕ) < (τ : ℕ) := k.2
    have hτρ' : (τ : ℕ) ≤ (ρ : ℕ) := (PNat.coe_le_coe _ _).2 hτρ
    have hρσ' : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe _ _).2 hρσ
    have h1 : (k : ℕ) % (ρ : ℕ) = (k : ℕ) := Nat.mod_eq_of_lt (lt_of_lt_of_le hk hτρ')
    have h2 : (k : ℕ) % (σ : ℕ) = (k : ℕ) := Nat.mod_eq_of_lt (lt_of_lt_of_le hk (hτρ'.trans hρσ'))
    show x ⟨((k : ℕ) % (ρ : ℕ)) % (σ : ℕ), _⟩ = x ⟨(k : ℕ) % (σ : ℕ), _⟩
    congr 1
    exact Fin.ext (congrArg (· % (σ : ℕ)) h1)
  bond_self σ := by
    funext x
    funext k
    show x ⟨(k : ℕ) % (σ : ℕ), _⟩ = x k
    congr 1
    exact Fin.ext (Nat.mod_eq_of_lt k.2)
  directed := pnat_directed

/-- Two coordinates of a thread of `finPowSystem` agree whenever they carry the same index `k`. -/
private theorem finPow_coord_eq {X : Type u} [TopologicalSpace X] (y : (finPowSystem X).Limit)
    (a b : ℕ+) (k : ℕ) (ha : k < (a : ℕ)) (hb : k < (b : ℕ)) :
    y.1 a ⟨k, ha⟩ = y.1 b ⟨k, hb⟩ := by
  have hab : a ≤ max a b := le_max_left a b
  have hbb : b ≤ max a b := le_max_right a b
  have hab' : (a : ℕ) ≤ ((max a b : ℕ+) : ℕ) := (PNat.coe_le_coe _ _).2 hab
  have hbb' : (b : ℕ) ≤ ((max a b : ℕ+) : ℕ) := (PNat.coe_le_coe _ _).2 hbb
  have hkm : (k : ℕ) % ((max a b : ℕ+) : ℕ) = k := Nat.mod_eq_of_lt (lt_of_lt_of_le ha hab')
  have e1 := congrFun (y.2 (max a b) a hab) ⟨k, ha⟩
  have e2 := congrFun (y.2 (max a b) b hbb) ⟨k, hb⟩
  have e1' : y.1 (max a b) ⟨k, lt_of_lt_of_le ha hab'⟩ = y.1 a ⟨k, ha⟩ :=
    (congrArg (y.1 (max a b)) (Fin.ext hkm.symm)).trans e1
  have e2' : y.1 (max a b) ⟨k, lt_of_lt_of_le hb hbb'⟩ = y.1 b ⟨k, hb⟩ :=
    (congrArg (y.1 (max a b)) (Fin.ext (Nat.mod_eq_of_lt (lt_of_lt_of_le hb hbb')).symm)).trans e2
  exact e1'.symm.trans e2'

/-- The homeomorphism between `ℕ → X` and the limit of `finPowSystem X`: a sequence is the thread of its
initial segments, and a thread is read off by its coordinates of index `n + 1`. -/
private noncomputable def finPowHomeo (X : Type u) [TopologicalSpace X] :
    (ℕ → X) ≃ₜ (finPowSystem X).Limit where
  toFun z := ⟨fun i k => z k, fun σ ρ hρσ => by
    funext k
    have hσ : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe _ _).2 hρσ
    show z ((k : ℕ) % (σ : ℕ)) = z k
    rw [Nat.mod_eq_of_lt (lt_of_lt_of_le k.2 hσ)]⟩
  invFun y := fun n => y.1 (Nat.succPNat n) ⟨n, Nat.lt_succ_self n⟩
  left_inv _ := rfl
  right_inv y := by
    apply Subtype.ext
    funext i
    funext k
    exact finPow_coord_eq y _ _ _ (Nat.lt_succ_self _) k.2
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun _ => continuous_pi fun k => continuous_apply (k : ℕ)
  continuous_invFun :=
    continuous_pi fun n => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtype_val)

/-- Engelking 3.8.D.finite-powers-not-normal (consequence stated in the item): the existence of a space
with Lindelöf finite powers and a non-normal countable power implies that the limit of an inverse sequence of
Lindelöf spaces need not be Lindelöf. The item notes that this last fact also has an easier proof, cited in
Problem 5.5.4(c). -/
theorem inverseSequence_limit_not_lindelof_of_finite_powers
    (h : Cited.exists_finite_powers_lindelof_countable_power_not_normal.{u}) :
    Cited.exists_inverse_sequence_lindelof_limit_not_lindelof.{u} := by
  obtain ⟨X, hX, hfin, hnn⟩ := h
  unfold Cited.exists_inverse_sequence_lindelof_limit_not_lindelof
  intro H
  have hL : IsLindelofSpace (finPowSystem X).Limit :=
    H (fun i : ℕ+ => Fin (i : ℕ) → X) (finPowSystem X) fun i => hfin (i : ℕ) i.pos
  have hN : IsNormalSpace (finPowSystem X).Limit := isNormalSpace_of_isLindelofSpace _ hL
  apply hnn
  rw [isNormalSpace_iff_t4Space] at hN ⊢
  have : T4Space (finPowSystem X).Limit := hN
  exact (finPowHomeo X).symm.t4Space

end Engelking
