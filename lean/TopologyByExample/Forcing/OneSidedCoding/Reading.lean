/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.OneSidedCoding.Fusion
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import Mathlib.Order.Filter.Finite

/-!
# Continuous reading of names for the one-sided coding

For countably many dense open sets, each condition has an extension `q`, without new values up to a
given number, such that every extension of `q` which is defined up to some number depending on `n`
belongs to the `n`-th set.

Let a name for a set of natural numbers be given which meets all rows of a relation `w`. We apply
this to extensions of `q` with given values up to `K` and with zeros at all other places. For each
row they put a number of this row into the named set after finitely many zeros. Hence the numbers
put into the set in this way form a set in the submodel which meets all rows, and any set which
meets all such sets of the submodel can be hit after finitely many zeros.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower Has.mono Free.mono definable_has definable_free
  not_free Open Corner uniform_nat mem_subsets)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B A e Y p q r s w D E F H K θ N R n : ZFSet.{u}}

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

/-- The condition `s` has the value `1` exactly at the places in `v`, among the free places of `r`
up to `K`. -/
def Vals (e r K v s : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, k ⊆ K → Free e r k → (Has e s k (zfNat 1) ↔ k ∈ v)

/-- The condition `s` is zero at the free places of `r` between `K` and `m`. -/
def Zeros (e r K m s : ZFSet.{u}) : Prop := ∀ k ∈ m, K ∈ k → Free e r k → Has e s k ∅

/-- The extensions of `r` with values `v` up to `K` followed by sufficiently many zeros put the
number `i` into the set named by `D`. -/
def Puts (C e D r K v i : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ C, s ⊆ r → Total e s K → Vals e r K v s → Zeros e r K m s →
    ∃ a ∈ C, s ⊆ a ∧ ZFSet.pair a i ∈ D

/-- For all values up to `K`, an element of each row of `w` is put into the set named by `D`. -/
def Reads (V : Set ZFSet.{u}) [TransitiveModel V] (C e w D K r : ZFSet.{u}) : Prop :=
  ∀ v ∈ powersetIn V ZFSet.omega.{u}, ∀ μ ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair μ i ∈ w ∧ Puts C e D r K v i

/-- The set named by `D` meets all rows of `w`. -/
def Names (C w D : ZFSet.{u}) : Prop :=
  ∀ r ∈ C, ∀ μ ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair μ i ∈ w ∧
    ∃ a ∈ C, a ⊆ r ∧ ZFSet.pair a i ∈ D

/-- The operations for reading names inside a submodel. -/
structure ReadClosed (V : Set ZFSet.{u}) [TransitiveModel V] (N C e w : ZFSet.{u}) : Prop where
  reads : ClosedSections N (ZFSet.prod ZFSet.omega C) [powersetIn V (ZFSet.prod C ZFSet.omega)]
    fun ν ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ C, ν 0 = ZFSet.pair K r ∧ Reads V C e w (ν 1) K r
  puts : ClosedSections N ZFSet.omega [powersetIn V ZFSet.omega, ZFSet.omega, C,
    powersetIn V (ZFSet.prod C ZFSet.omega)] fun ν ↦ Puts C e (ν 4) (ν 3) (ν 2) (ν 1) (ν 0)

/-- A single parameter makes the operations for reading available. -/
theorem exists_readCode {C : ZFSet.{u}} (hC : C ∈ V) (he : e ∈ V) (hw : w ∈ V) :
    ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → ReadClosed V N C e w := by
  have hω := omega_mem (M := V)
  have hh := definable_has he
  have hf := definable_free he
  have hPω := powersetIn_mem hω
  have hP := powersetIn_mem (prod_mem hC hω)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h0 := empty_mem V
  obtain ⟨c₁, hc₁, h₁⟩ := code_sections (V := V)
    (domains := [powersetIn V (ZFSet.prod C ZFSet.omega)]) (prod_mem hω hC) (by simp [hP])
    (R := fun ν ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ C, ν 0 = ZFSet.pair K r ∧
      Reads V C e w (ν 1) K r)
    (by unfold Reads Puts Vals Zeros Total; zfdef [hh, hf])
  obtain ⟨c₂, hc₂, h₂⟩ := code_sections (V := V) (domains := [powersetIn V ZFSet.omega,
      ZFSet.omega, C, powersetIn V (ZFSet.prod C ZFSet.omega)]) hω (by simp [hP, hPω, hω, hC])
    (R := fun ν ↦ Puts C e (ν 4) (ν 3) (ν 2) (ν 1) (ν 0))
    (by unfold Puts Vals Zeros Total; zfdef [hh, hf])
  refine ⟨_, pair_mem hc₁ hc₂, fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, n₂⟩ := hm.unpair hN
  exact ⟨h₁ θ N hm n₁, h₂ θ N hm n₂⟩

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- Every condition can be extended to be defined up to a given number. -/
theorem exists_total_le (hs : s ∈ Cnd V B A e Y) (K : ℕ) :
    ∃ t ∈ Cnd V B A e Y, t ⊆ s ∧ Total e t (zfNat K) := by
  obtain ⟨t, ht, hts, h⟩ := S.coding.exists_total hs (K + 1)
  refine ⟨t, ht, hts, fun k hk hkK ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact h _ (zfNat_mem_iff.mpr (Nat.lt_succ_iff.mpr (zfNat_subset_iff.mp hkK)))

/-- Requirements given by dense open sets of the submodel can be met. -/
theorem meets_open (hcl : DecideClosed V N (Cnd V B A e Y) e) (hE : Open (Cnd V B A e Y) p E)
    (hEV : E ∈ V) (hEN : E ∈ N) (hR : ∀ s ∈ E, ZFSet.pair n s ∈ R) (hr : r ∈ Cnd V B A e Y)
    (hrp : r ⊆ p) : Meets N (Cnd V B A e Y) e R n r := by
  have hC := S.memC
  have hDN : ZFSet.sep (fun z ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y, z = ZFSet.pair K r ∧
      Decides (Cnd V B A e Y) e E K r) (ZFSet.prod ZFSet.omega (Cnd V B A e Y)) ∈ N :=
    hcl [E] (.cons ⟨hEN, (mem_powersetIn hC).mpr ⟨hEV, hE.sub⟩⟩ .nil)
  refine ⟨_, hDN, ZFSet.sep_subset, fun K ↦ ?_, fun K r' _ hr' _ ↦ ⟨0, fun s hs hsr hsK _ ↦
    hR s ((pair_mem_sec.mp hr').2.2 s hs hsr hsK)⟩⟩
  obtain ⟨-, -, t, ht, htr, htF, hdec⟩ := S.coding.exists_decided (σ := Unit) (p := r)
    (Γ := fun _ s ↦ s ∈ E) (fun _ s hs hsr ↦ by
      obtain ⟨s', hs', h⟩ := hE.dense s hs fun _ h ↦ hrp (hsr h)
      exact ⟨(), le_rfl, s', hE.sub hs', h, hs'⟩)
    (fun _ _ s s' h _ hs' hss ↦ hE.down s h s' hs' hss) hr (fun _ h ↦ h)
    (front_mem S.meme (trans hC hr) K) front_subset (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) ()
  refine ⟨t, ht, htr, fun k hk hkK hf ↦ ?_, pair_mem_sec.mpr ⟨zfNat_mem_omega K, ht,
    fun s hs hst hsK ↦ hdec s hs hst hsK.front⟩⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact htF _ (mem_front.mpr ⟨zfNat_subset_iff.mp hkK, hf⟩)

/-- **Continuous reading.** For countably many dense open sets, given as the sections of `E`, each
condition has an extension `q` without new values up to a given number, such that all extensions of
`q` which are defined up to some number belong to the `n`-th set. -/
theorem exists_read (hE : E ∈ V) (hp : p ∈ Cnd V B A e Y)
    (hdown : ∀ n : ℕ, ∀ r ∈ Cnd V B A e Y, ∀ s ∈ Cnd V B A e Y, ZFSet.pair (zfNat n) r ∈ E →
      s ⊆ r → ZFSet.pair (zfNat n) s ∈ E)
    (hdense : ∀ n : ℕ, ∀ r ∈ Cnd V B A e Y, r ⊆ p → ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧
      ZFSet.pair (zfNat n) s ∈ E) (K₀ : ℕ) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ Keeps e p q (zfNat K₀) ∧ ∀ n : ℕ, ∃ m : ℕ,
      ∀ s ∈ Cnd V B A e Y, s ⊆ q → Total e s (zfNat m) → ZFSet.pair (zfNat n) s ∈ E := by
  have hC := S.memC
  have hpV := trans hC hp
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨c₁, hc₁, hdec⟩ := exists_decideCode hC S.meme
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [Cnd V B A e Y, E, p, c₀, c₁]) (by
    simp [hC, hE, hpV, hc₀, hc₁])
  have hCN := hN (Cnd V B A e Y) (by simp)
  have hEN := hN E (by simp)
  have hpN := hN p (by simp)
  have hsec (n : ℕ) : ZFSet.sep (fun s ↦ ZFSet.pair (zfNat n) s ∈ E) (Cnd V B A e Y) ∈ N :=
    hm.section_mem hCN hEN (elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
      ⟨_, hpN⟩ (zfNat_mem_omega n))
  obtain ⟨q, hq, hqp, hqK, hfus⟩ := S.fusion hm (hstep θ N hm (hN c₀ (by simp))) hE hp hpN
    (fun n s _ hs hsp ↦ S.meets_open (hdec θ N hm (hN c₁ (by simp))) (p := p)
      (E := ZFSet.sep (fun s ↦ ZFSet.pair (zfNat n) s ∈ E) (Cnd V B A e Y))
      ⟨ZFSet.sep_subset, fun r hr t ht htr ↦ ZFSet.mem_sep.mpr ⟨ht, hdown n r
        (ZFSet.mem_sep.mp hr).1 t ht (ZFSet.mem_sep.mp hr).2 htr⟩, fun r hr hrp ↦ by
          obtain ⟨t, ht, htr, h⟩ := hdense n r hr hrp
          exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, h⟩, htr⟩⟩ (hm.trans (hsec n)) (hsec n)
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hs hsp) K₀
  refine ⟨q, hq, hqp, hqK, fun n ↦ ?_⟩
  obtain ⟨m, r, -, -, hqr, -, h⟩ := hfus n
  exact ⟨m, fun s hs hsq ↦ h s hs fun _ h ↦ hqr (hsq h)⟩

/-- Below each condition there is one, without new values up to `K`, which reads a given name along
zeros. -/
theorem exists_reads (hw : w ∈ V) (hD : D ∈ V) (hT : Names (Cnd V B A e Y) w D)
    (hp : p ∈ Cnd V B A e Y) (K : ℕ) :
    ∃ r ∈ Cnd V B A e Y, r ⊆ p ∧ Keeps e p r (zfNat K) ∧
      Reads V (Cnd V B A e Y) e w D (zfNat K) r := by
  have hC := S.memC
  have hω := omega_mem (M := V)
  let P μ s := ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair μ i ∈ w ∧
    ∃ a ∈ Cnd V B A e Y, s ⊆ a ∧ ZFSet.pair a i ∈ D
  let E := ZFSet.pairSep P ZFSet.omega (Cnd V B A e Y)
  have hE : E ∈ V := pairSep_mem (by unfold P; zfdef) hω hC
  have hEi {μ s} : ZFSet.pair μ s ∈ E ↔ μ ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧ P μ s := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  obtain ⟨r, hr, hrp, hrK, hread⟩ := S.exists_read hE hp
    (fun n r _ s hs h hsr ↦ by
      obtain ⟨hn, -, i, hi, hiw, a, ha, hra, haD⟩ := hEi.mp h
      exact hEi.mpr ⟨hn, hs, i, hi, hiw, a, ha, fun _ h ↦ hra (hsr h), haD⟩)
    (fun n r hr _ ↦ by
      obtain ⟨i, hi, hiw, a, ha, har, haD⟩ := hT r hr _ (zfNat_mem_omega n)
      exact ⟨a, ha, har, hEi.mpr ⟨zfNat_mem_omega n, ha, i, hi, hiw, a, ha, fun _ h ↦ h, haD⟩⟩) K
  refine ⟨r, hr, hrp, hrK, fun v hv μ hμ ↦ ?_⟩
  obtain ⟨μ, rfl⟩ := mem_omega_iff.mp hμ
  obtain ⟨m, hm⟩ := hread μ
  have hvV := ((mem_powersetIn hω).mp hv).1
  -- the weakest extension with values `v` up to `K` and zeros up to `m`
  obtain ⟨c, hc, hcr, hcF, hmin⟩ := S.coding.exists_corner hr (front_mem S.meme (trans hC hr) m)
    (v := v ∩ zfNat (K + 1)) (TransitiveModel.inter_mem hvV (trans hω (zfNat_mem_omega _)))
    front_subset fun k hk ↦ (ZFSet.mem_sep.mp hk).2
  obtain ⟨-, -, i, hi, hiw, a, ha, hca, haD⟩ := hEi.mp (hm c hc hcr (total_of_front hcr hcF))
  refine ⟨i, hi, hiw, _, zfNat_mem_omega (m + 1), fun s hs hsr hsK hsv hs0 ↦
    ⟨a, ha, fun _ h ↦ hca (hmin s hs hsr (fun k hk ↦ ?_) h), haD⟩⟩
  obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp (front_subset hk)
  obtain ⟨hkm, hf⟩ := mem_front.mp hk
  have hkω := zfNat_mem_omega.{u} k
  rcases le_or_gt k K with hkK | hkK
  · refine ⟨hsK _ hkω (zfNat_subset_iff.mpr hkK), ?_⟩
    rw [hsv _ hkω (zfNat_subset_iff.mpr hkK) hf, ZFSet.mem_inter]
    exact and_iff_left (zfNat_mem_iff.mpr (by omega))
  · have h0 := hs0 _ (zfNat_mem_iff.mpr (by omega)) (zfNat_mem_iff.mpr hkK) hf
    refine ⟨not_free.mpr (.inl h0), fun h ↦ ?_, fun h ↦ (S.coding.single hs hkω h0 h).elim⟩
    exact absurd (zfNat_mem_iff.mp (ZFSet.mem_inter.mp h).2) (by omega)

/-- **Requirements given by names can be met.** If the set `H` meets all members of the submodel
which meet all rows of `w`, then for each name in the submodel for such a set the requirement that
some element of `H` is put into the set can be met. -/
theorem meets_table (hm : Model V θ N) (hcl : ReadClosed V N (Cnd V B A e Y) e w) (hw : w ∈ V)
    (hD : D ∈ powersetIn V (ZFSet.prod (Cnd V B A e Y) ZFSet.omega)) (hDN : D ∈ N)
    (hT : Names (Cnd V B A e Y) w D)
    (hit : ∀ W ∈ N, RowHitting.MeetsSet w W → ∃ i ∈ W, i ∈ H)
    (hR : ∀ s ∈ Cnd V B A e Y, (∃ a ∈ Cnd V B A e Y, s ⊆ a ∧ ∃ i ∈ H, ZFSet.pair a i ∈ D) →
      ZFSet.pair n s ∈ R) (hr : r ∈ Cnd V B A e Y) :
    Meets N (Cnd V B A e Y) e R n r := by
  have hC := S.memC
  have hω := omega_mem (M := V)
  have hDV := hm.trans hDN
  have hEN : ZFSet.sep (fun z ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y, z = ZFSet.pair K r ∧
      Reads V (Cnd V B A e Y) e w D K r) (ZFSet.prod ZFSet.omega (Cnd V B A e Y)) ∈ N :=
    hcl.reads [D] (.cons ⟨hDN, hD⟩ .nil)
  refine ⟨_, hEN, ZFSet.sep_subset, fun K ↦ ?_, fun K t htN ht _ ↦ ?_⟩
  · obtain ⟨t, ht, htr, htK, h⟩ := S.exists_reads hw hDV hT hr K
    exact ⟨t, ht, htr, htK, pair_mem_sec.mpr ⟨zfNat_mem_omega K, ht, h⟩⟩
  obtain ⟨-, ht, hread⟩ := pair_mem_sec.mp ht
  have hωN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hDN⟩
  have key := uniform_nat (V := V) (m := K + 1) (R := fun v m ↦ ∃ i ∈ H,
    ∀ s ∈ Cnd V B A e Y, s ⊆ t → Total e s (zfNat K) → Vals e t (zfNat K) v s →
      Zeros e t (zfNat K) (zfNat m) s → ∃ a ∈ Cnd V B A e Y, s ⊆ a ∧ ZFSet.pair a i ∈ D)
    fun v hv ↦ by
      obtain ⟨hvV, hvK⟩ := (mem_powersetIn (trans hω (zfNat_mem_omega _))).mp hv
      have hvω : v ∈ powersetIn V ZFSet.omega := (mem_powersetIn hω).mpr ⟨hvV, fun k hk ↦
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega (K + 1)) (hvK hk)⟩
      have hvN : v ∈ N := by
        refine hm.finite_mem hDN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_
          (size_mono hvK))) fun z hz ↦ hωN (((mem_powersetIn hω).mp hvω).2 hz)
        rw [size_zfNat]; exact ENat.natCast_ne_top _
      have hWN : ZFSet.sep (Puts (Cnd V B A e Y) e D t (zfNat K) v) ZFSet.omega ∈ N :=
        hcl.puts [v, zfNat K, t, D] (.cons ⟨hvN, hvω⟩ (.cons ⟨hωN (zfNat_mem_omega K),
          zfNat_mem_omega K⟩ (.cons ⟨htN, ht⟩ (.cons ⟨hDN, hD⟩ .nil))))
      obtain ⟨i, hi, hiH⟩ := hit _ hWN ⟨ZFSet.sep_subset, fun μ hμ ↦ by
        obtain ⟨i, hi, hiw, h⟩ := hread v hvω μ hμ
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hiw⟩⟩
      obtain ⟨-, m, hmω, h⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
      filter_upwards [Filter.eventually_ge_atTop m] with m' hm'
      exact ⟨i, hiH, fun s hs hst hsK hsv hs0 ↦ h s hs hst hsK hsv fun k hk ↦
        hs0 k (zfNat_subset_iff.mpr hm' hk)⟩
  obtain ⟨m, hm'⟩ := key.exists
  refine ⟨m, fun s hs hst hsK hs0 ↦ hR s hs ?_⟩
  obtain ⟨i, hiH, h⟩ := hm' _ (mem_subsets
    (S.coding.values_mem hs (trans hω (zfNat_mem_omega (K + 1)))) ZFSet.sep_subset)
  refine (h s hs hst hsK (fun k hk hkK _ ↦ ?_) fun k hk hKk hf ↦ ?_).imp
    fun a ⟨ha, hsa, haD⟩ ↦ ⟨ha, hsa, i, hiH, haD⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    rw [ZFSet.mem_sep]
    exact (and_iff_right (zfNat_mem_iff.mpr (Nat.lt_succ_iff.mpr (zfNat_subset_iff.mp hkK)))).symm
  · obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hk
    exact hs0 k (zfNat_mem_iff.mp hKk) (zfNat_mem_iff.mp hk) hf

end Setting

end TopologyByExample.Forcing.OneSidedCoding
