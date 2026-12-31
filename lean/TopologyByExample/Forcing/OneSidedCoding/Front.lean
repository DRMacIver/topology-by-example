/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Fusion
public import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Decisions at finite fronts and fusion for one-sided coding

The parameter of a dense open relation can be strengthened as each assignment to the
front is considered. This gives a single parameter and condition working for every
assignment. In the fusion argument it is enough to give, for each requirement and
current condition, one set in the submodel which can be reached this way at every front.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit
open BoundedQSet (Free Has.mono definable_free)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y r s p θ N R K : ZFSet.{u}}

/-- The places up to `K` at which `r` is not defined. -/
def front (e r : ZFSet.{u}) (K : ℕ) : ZFSet.{u} := ZFSet.sep (Free e r) (zfNat (K + 1))

/-- A place up to `K` belongs to the front if it is free. -/
theorem mem_front {K k : ℕ} : zfNat k ∈ front e r K ↔ k ≤ K ∧ Free e r (zfNat k) :=
  ZFSet.mem_sep.trans (and_congr_left' (zfNat_mem_iff.trans Nat.lt_succ_iff))

/-- The front is finite. -/
theorem front_subset {K : ℕ} : front e r K ⊆ zfNat (K + 1) := ZFSet.sep_subset

/-- An extension defined on the front is defined up to `K`. -/
theorem total_of_front (hsr : s ⊆ r) {K : ℕ} (h : ∀ k ∈ front e r K, ¬Free e s k) :
    Total e s (zfNat K) := by
  intro k hk hkK hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact h _ (mem_front.mpr ⟨zfNat_subset_iff.mp hkK, fun b hb hh ↦ hf b hb (hh.mono hsr)⟩) hf

/-- An extension defined up to `K` is defined on the front. -/
theorem Total.front {K : ℕ} (h : Total e s (zfNat K)) : ∀ k ∈ front e r K, ¬Free e s k := by
  intro k hk
  obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp (front_subset hk)
  exact h _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr (mem_front.mp hk).1)

/-- Definability of the front. -/
theorem front_mem (he : e ∈ V) (hr : r ∈ V) (K : ℕ) : front e r K ∈ V := by
  have hf := definable_free he
  exact sep_mem_of_definable (by zfdef [hf]) (trans omega_mem (zfNat_mem_omega _))

/-- The pairs of a number and a condition with a given property. -/
theorem pair_mem_sec {P : ZFSet.{u} → ZFSet.{u} → Prop} {C : ZFSet.{u}} :
    ZFSet.pair K r ∈ ZFSet.sep (fun z ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ C, z = ZFSet.pair K r ∧ P K r)
      (ZFSet.prod ZFSet.omega C) ↔ K ∈ ZFSet.omega ∧ r ∈ C ∧ P K r := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h₁, h₂, h₃⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩, _, h₁, _, h₂, rfl, h₃⟩⟩
  rintro ⟨-, K', h₁, r', h₂, h, h₃⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨h₁, h₂, h₃⟩

/-- All extensions of `r` defined up to `K` belong to `E`. -/
def Decides (C e E K r : ZFSet.{u}) : Prop := ∀ s ∈ C, s ⊆ r → Total e s K → s ∈ E

/-- The submodel contains the relation `Decides` for each of its sets of conditions. -/
def DecideClosed (V : Set ZFSet.{u}) [TransitiveModel V] (N C e : ZFSet.{u}) : Prop :=
  ClosedSections N (ZFSet.prod ZFSet.omega C) [powersetIn V C] fun ν ↦
    ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ C, ν 0 = ZFSet.pair K r ∧ Decides C e (ν 1) K r

/-- A single parameter gives closure under `Decides`. -/
theorem exists_decideCode {C : ZFSet.{u}} (hC : C ∈ V) (he : e ∈ V) :
    ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → DecideClosed V N C e := by
  have hf := definable_free he
  exact code_sections (V := V) (domains := [powersetIn V C]) (prod_mem omega_mem hC)
    (by simp [powersetIn_mem hC])
    (R := fun ν ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ C, ν 0 = ZFSet.pair K r ∧ Decides C e (ν 1) K r)
    (by unfold Decides Total; zfdef [hf])

namespace Setting

variable (S : Setting V B A e Y)

local notation "𝒞" => Cnd V B A e Y

include S

/-- Every condition can be extended to be defined up to a given number. -/
theorem exists_total_le (hs : s ∈ Cnd V B A e Y) (K : ℕ) :
    ∃ t ∈ Cnd V B A e Y, t ⊆ s ∧ Total e t (zfNat K) := by
  obtain ⟨t, ht, hts, h⟩ := S.coding.exists_total hs (K + 1)
  refine ⟨t, ht, hts, fun k hk hkK ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact h _ (zfNat_mem_iff.mpr (Nat.lt_succ_iff.mpr (zfNat_subset_iff.mp hkK)))

/-- Meet a dense open relation simultaneously for all assignments up to `K`, leaving
the free coordinates up to `K` free. -/
theorem decide_front {σ : Type*} [Preorder σ] {Γ : σ → ZFSet.{u} → Prop}
    (hΓ : ∀ x s, s ∈ 𝒞 → s ⊆ r → ∃ y, x ≤ y ∧ ∃ t ∈ 𝒞, t ⊆ s ∧ Γ y t)
    (hmono : ∀ x y s t, Γ x s → x ≤ y → t ∈ 𝒞 → t ⊆ s → Γ y t)
    (hr : r ∈ 𝒞) (K : ℕ) (x : σ) :
    ∃ y, x ≤ y ∧ ∃ t ∈ 𝒞, t ⊆ r ∧ Keeps e r t (zfNat K) ∧
      ∀ s ∈ 𝒞, s ⊆ t → Total e s (zfNat K) → Γ y s := by
  obtain ⟨y, hxy, t, ht, htr, htF, hdec⟩ := S.coding.exists_decided hΓ hmono hr
    (fun _ h ↦ h) (front_mem S.meme (trans S.memC hr) K) front_subset
    (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) x
  refine ⟨y, hxy, t, ht, htr, fun k hk hkK hf ↦ ?_, fun s hs hst hsK ↦ hdec s hs hst hsK.front⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact htF _ (mem_front.mpr ⟨zfNat_subset_iff.mp hkK, hf⟩)

/-- It suffices to decide one set of successful conditions from the submodel. -/
theorem meets_decided (hcl : DecideClosed V N 𝒞 e) {E n : ZFSet.{u}} (hEN : E ∈ N)
    (hEV : E ∈ V) (hEC : E ⊆ 𝒞) (hER : ∀ s ∈ E, ZFSet.pair n s ∈ R)
    (hK : ∀ K : ℕ, ∃ t ∈ 𝒞, t ⊆ r ∧ Keeps e r t (zfNat K) ∧ Decides 𝒞 e E (zfNat K) t) :
    Meets N 𝒞 e R n r := by
  have hDN : ZFSet.sep (fun z ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ t ∈ 𝒞, z = ZFSet.pair K t ∧
      Decides 𝒞 e E K t) (ZFSet.prod ZFSet.omega 𝒞) ∈ N :=
    hcl [E] (.cons ⟨hEN, (mem_powersetIn S.memC).mpr ⟨hEV, hEC⟩⟩ .nil)
  refine ⟨_, hDN, ZFSet.sep_subset, fun K ↦ ?_,
    fun K t _ ht _ ↦ ⟨0, fun s hs hst hsK _ ↦ hER s ((pair_mem_sec.mp ht).2.2 s hs hst hsK)⟩⟩
  obtain ⟨t, ht, htr, htK, hdec⟩ := hK K
  exact ⟨t, ht, htr, htK, pair_mem_sec.mpr ⟨zfNat_mem_omega K, ht, hdec⟩⟩

/-- Fuse countably many requirements using sets of successful conditions in the submodel.
The choice of such a set can depend on the current condition, but works at every front. -/
theorem fusion_decided (hm : Model V θ N) (hcl : StepClosed V N 𝒞 A B e)
    (hd : DecideClosed V N 𝒞 e) (hR : R ∈ V) (hp : p ∈ 𝒞) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p →
      ∃ E ∈ N, E ⊆ 𝒞 ∧ (∀ s ∈ E, ZFSet.pair (zfNat n) s ∈ R) ∧
        ∀ K : ℕ, ∃ t ∈ 𝒞, t ⊆ r ∧ Keeps e r t (zfNat K) ∧ Decides 𝒞 e E (zfNat K) t) :
    ∃ q ∈ 𝒞, q ⊆ p ∧ ∀ n : ℕ, ∀ s ∈ 𝒞, s ⊆ q →
      ∃ t ∈ 𝒞, t ⊆ s ∧ ZFSet.pair (zfNat n) t ∈ R := by
  obtain ⟨q, hq, hqp, -, hfus⟩ := S.fusion hm hcl hR hp hpN (fun n r hrN hr hrp ↦ by
    obtain ⟨E, hEN, hEC, hER, hK⟩ := h n r hrN hr hrp
    exact S.meets_decided hd hEN (hm.trans hEN) hEC hER hK) 0
  refine ⟨q, hq, hqp, fun n s hs hsq ↦ ?_⟩
  obtain ⟨m, r, -, -, hqr, -, hdec⟩ := hfus n
  obtain ⟨t, ht, hts, htm⟩ := S.exists_total_le hs m
  exact ⟨t, ht, hts, hdec t ht (fun _ h ↦ hqr (hsq (hts h))) htm⟩

end Setting

end TopologyByExample.Forcing.OneSidedCoding
