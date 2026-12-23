/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Step
import all TopologyByExample.Forcing.BoundedQSet.Fusion
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Order.Filter.Finite

/-!
# Fusion for the one-sided coding

Let `N` be a countable elementary submodel. Suppose that countably many requirements are given, and
that each of them can be met below each condition of `N` in the following way: some relation in `N`
gives extensions `r` without new values up to `K`, and all extensions of `r` which are defined up to
`K` and are zero at the other places up to some number `m` meet the requirement. The number `m` need
not be given by a function in `N`. Then there is a condition `q` such that the `n`-th requirement is
met by all extensions of `q` which are defined up to some number depending on `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower Has.mono Free.mono definable_has definable_free
  empty_mem_two one_mem_two one_ne_empty mem_two not_free)

/-- Below the condition `p` the requirement `n` can be met by means of a relation in the
submodel `N`, following conditions by zeros. -/
def Meets (N C e R n p : ZFSet.{u}) : Prop :=
  ∃ D ∈ N, D ⊆ ZFSet.prod ZFSet.omega C ∧
    (∀ K : ℕ, ∃ r ∈ C, r ⊆ p ∧ Keeps e p r (zfNat K) ∧ ZFSet.pair (zfNat K) r ∈ D) ∧
    ∀ K : ℕ, ∀ r ∈ N, ZFSet.pair (zfNat K) r ∈ D → r ⊆ p → ∃ m : ℕ, ∀ s ∈ C, s ⊆ r →
      Total e s (zfNat K) →
      (∀ k : ℕ, K < k → k < m → Free e r (zfNat k) → Has e s (zfNat k) ∅) → ZFSet.pair n s ∈ R

/-- The condition `s` can follow `p` at stage `n` of the construction, with new values only
beyond `K`. -/
def Move (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e R ν δ n p K s : ZFSet.{u}) : Prop :=
  (s ⊆ p ∧ Keeps e p s K ∧ ∀ t ∈ C, t ⊆ s → Total e t K → ZFSet.pair n t ∈ R) ∧
  (∀ l ∈ aleph1In V, ZFSet.pair n l ∈ ν → Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e s k) ∧
  (∀ k ∈ ZFSet.omega.{u}, K ∈ k → ZFSet.pair δ k ∈ B → ¬Has e s k (zfNat 1)) ∧
  (Ev fun k ↦ ZFSet.pair δ k ∈ B → Free e s k) ∧ ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair c s ∈ ν

/-- The number `M` is large enough to continue after the condition `s`. -/
def Next (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e R ν δ n p K M s : ZFSet.{u}) : Prop :=
  Move V C A B e R ν δ n p K s ∧
  (∀ k ∈ ZFSet.omega.{u}, M ⊆ k → ZFSet.pair δ k ∈ B → Free e s k) ∧
  (∃ c ∈ M, ZFSet.pair c s ∈ ν) ∧
  ∀ K' ∈ ZFSet.omega.{u}, M ⊆ K' → ZFSet.pair δ K' ∈ B →
    ∃ s' ∈ C, Move V C A B e R ν δ (insert n n) s K' s'

/-- The number `M` is large enough for all conditions and stages with numbers up to `x`. -/
def MoveBound (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e R ν δ p₀ x M : ZFSet.{u}) : Prop :=
  ∀ c ∈ insert x x, ∀ p ∈ C, ZFSet.pair c p ∈ ν → p ⊆ p₀ → ∀ n ∈ insert x x,
    (∃ s ∈ C, Move V C A B e R ν δ n p x s) → ∃ s ∈ C, Next V C A B e R ν δ n p x M s

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p p₀ q θ N R ν δ : ZFSet.{u}}

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- A next condition exists for almost all points of the row of the tower at the height of `N`. -/
private theorem exists_move (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hν : IsSurjection ZFSet.omega N ν) (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (n : ℕ)
    (h : Meets N (Cnd V B A e Y) e R (zfNat n) p) :
    ∀ᶠ K : ℕ in Filter.atTop, ZFSet.pair (Model.height V N) (zfNat K) ∈ B →
      ∃ s ∈ Cnd V B A e Y,
        Move V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p (zfNat K) s := by
  obtain ⟨D, hDN, hD, hDr, hDm⟩ := h
  obtain ⟨l, hl, hlN, hln⟩ : ∃ l ∈ aleph1In V, l ∈ N ∧
      ∀ l' ∈ aleph1In V, ZFSet.pair (zfNat n) l' ∈ ν → l' = l := by
    by_cases hex : ∃ l ∈ aleph1In V, ZFSet.pair (zfNat n) l ∈ ν
    · obtain ⟨l, hl, hln⟩ := hex
      exact ⟨l, hl, (ZFSet.pair_mem_prod.mp (hν.1.1 hln)).2,
        fun l' _ h ↦ (isFunction_of_isFunc hν.1).2 _ _ _ h hln⟩
    · exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero, elemSubmodel_omega_subset hm.mem
        hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩ ZFSet.omega_zero,
        fun l' hl' h ↦ (hex ⟨l', hl', h⟩).elim⟩
  filter_upwards [S.exists_step hm hcl hp hpN hDN hD hDr] with K hK hKB
  obtain ⟨r, hrN, hr, hrp, hrK, hrD, hrB⟩ := hK hKB
  obtain ⟨m, hm'⟩ := hDm K r hrN hrD hrp
  obtain ⟨M, s, hsN, hs, hsr, hsK, hs0, hsl, hs1, hsM⟩ :=
    S.exists_followed hm hcl hr hrN hl hlN hrB m
  obtain ⟨c, hc, hcs⟩ := hν.2 s hsN
  refine ⟨s, hs, ⟨fun _ h ↦ hrp (hsr h), hrK.trans hsK, fun t ht hts htK ↦ ?_⟩,
    fun l' hl' h ↦ hln l' hl' h ▸ ev_iff.mpr hsl, fun k hk hKk hkB ↦ ?_,
    ev_iff.mpr (Filter.eventually_atTop.mpr ⟨M, hsM⟩), c, hc, hcs⟩
  · exact hm' t ht (fun _ h ↦ hsr (hts h)) htK fun k h₁ h₂ h₃ ↦ (hs0 k h₁ h₂ h₃).mono hts
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact hs1 k (zfNat_mem_iff.mp hKk) hkB

/-- There is a bound for the next conditions for all stages up to a given number. -/
private theorem exists_bound (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hν : IsSurjection ZFSet.omega N ν)
    (h : ∀ n : ℕ, ∀ p ∈ N, p ∈ Cnd V B A e Y → p ⊆ p₀ →
      Meets N (Cnd V B A e Y) e R (zfNat n) p) (x : ℕ) :
    ∃ M : ℕ, MoveBound V (Cnd V B A e Y) A B e R ν (Model.height V N) p₀ (zfNat x) (zfNat M) := by
  have key : ∀ᶠ M : ℕ in Filter.atTop, ∀ c ∈ Finset.range (x + 1), ∀ n ∈ Finset.range (x + 1),
      ∀ p ∈ Cnd V B A e Y, ZFSet.pair (zfNat c) p ∈ ν → p ⊆ p₀ →
        (∃ s ∈ Cnd V B A e Y,
          Move V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p (zfNat x) s) →
        ∃ s ∈ Cnd V B A e Y, Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p
          (zfNat x) (zfNat M) s := by
    refine (Filter.eventually_all_finset _).mpr fun c _ ↦
      (Filter.eventually_all_finset _).mpr fun n _ ↦ ?_
    by_cases hex : ∃ p ∈ Cnd V B A e Y, ZFSet.pair (zfNat c) p ∈ ν ∧ p ⊆ p₀ ∧
        ∃ s ∈ Cnd V B A e Y,
          Move V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p (zfNat x) s
    · obtain ⟨p, -, hcp, hpp, s, hs, hmv⟩ := hex
      obtain ⟨d, hd, hds⟩ := hmv.2.2.2.2
      have hsN := (ZFSet.pair_mem_prod.mp (hν.1.1 hds)).2
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      obtain ⟨z, hz⟩ := Filter.eventually_atTop.mp ((ev_iff.mp hmv.2.2.2.1).and
        (S.exists_move hm hcl hν hs hsN (n + 1) (h _ s hsN hs fun _ h ↦ hpp (hmv.1.1 h))))
      filter_upwards [Filter.eventually_ge_atTop z, Filter.eventually_gt_atTop d]
        with M hzM hdM p' _ hcp' _ _
      obtain rfl := (isFunction_of_isFunc hν.1).2 _ _ _ hcp hcp'
      refine ⟨s, hs, hmv, fun k hk hMk ↦ ?_, ⟨_, zfNat_mem_iff.mpr hdM, hds⟩, fun k hk hMk ↦ ?_⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact (hz k (hzM.trans (zfNat_subset_iff.mp hMk))).1
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact (hz k (hzM.trans (zfNat_subset_iff.mp hMk))).2
    · exact .of_forall fun M p hp h₁ h₂ h₃ ↦ (hex ⟨p, hp, h₁, h₂, h₃⟩).elim
  obtain ⟨M, hM⟩ := key.exists
  refine ⟨M, fun c hc p hp hcp hpp n hn hs ↦ ?_⟩
  obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp (show c ∈ zfNat (x + 1) from hc)
  obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp (show n ∈ zfNat (x + 1) from hn)
  exact hM c (Finset.mem_range.mpr (zfNat_mem_iff.mp hc)) n
    (Finset.mem_range.mpr (zfNat_mem_iff.mp hn)) p hp hcp hpp hs

/-- The rows of the tower decrease. -/
private theorem row_mono {i j : ZFSet.{u}} (hj : j ∈ aleph1In V) (hij : i = j ∨ i ∈ j) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair i (zfNat k) ∈ B := by
  rcases hij with rfl | hij
  · exact .of_forall fun _ h ↦ h
  · exact ev_iff.mp (S.tower.1 j hj i hij)

/-- The sequence of conditions of the construction. -/
private theorem exists_run (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hν : IsSurjection ZFSet.omega N ν) (hνV : ν ∈ V) (hR : R ∈ V)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ Cnd V B A e Y → r ⊆ p →
      Meets N (Cnd V B A e Y) e R (zfNat n) r) (K₀ : ℕ) :
    ∃ j ∈ aleph1In V, (Model.height V N = j ∨ Model.height V N ∈ j) ∧
      ∃ f ∈ V, ∃ a : ℕ → ZFSet.{u}, ∃ b : ℕ → ℕ, a 0 = p ∧ K₀ ≤ b 0 ∧ StrictMono b ∧
        (∀ i x, (∃ y ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat i) (ZFSet.pair x y) ∈ f) ↔ x = a i) ∧
        (∀ k, b 0 ≤ k → ZFSet.pair j (zfNat k) ∈ B →
          ZFSet.pair (Model.height V N) (zfNat k) ∈ B) ∧
        (∀ l ∈ j, (Model.height V N = l ∨ Model.height V N ∈ l) → ∃ n : ℕ, ∀ i, n ≤ i →
          ∃ k, b i < k ∧ k ≤ b (i + 1) ∧ ZFSet.pair l (zfNat k) ∈ A ∧
            Free e (a (i + 1)) (zfNat k)) ∧
        ∀ i, a i ∈ Cnd V B A e Y ∧ ∃ M : ℕ,
          Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat i) (a i) (zfNat (b i))
            (zfNat M) (a (i + 1)) ∧ ∀ y, b i < y → ZFSet.pair j (zfNat y) ∈ B → M < y := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hA := S.memA
  have hB := S.memB
  have h1 := aleph1In_mem (M := V)
  have hδ := hm.height_mem
  have hδV := trans h1 hδ
  have hh := definable_has S.meme
  have hfr := definable_free S.meme
  have hpV := trans hC hp
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  obtain ⟨j, hj, hδj, hjδ, hgap⟩ := S.toSetting.exists_row (δ := Model.height V N)
    (P := MoveBound V (Cnd V B A e Y) A B e R ν (Model.height V N) p)
    (by unfold MoveBound Next Move Keeps Total Ev; zfdef [hh, hfr])
    (S.exists_bound hm hcl hν h) hδ
  have hjV := trans h1 hj
  obtain ⟨σ, hσ, hσf, hσi⟩ := isCountableIn_of_mem_aleph1In hj
  obtain ⟨c₀, hc₀, hcp⟩ := hν.2 p hpN
  obtain ⟨c₀, rfl⟩ := mem_omega_iff.mp hc₀
  obtain ⟨a₀, ha₀⟩ := Filter.eventually_atTop.mp ((hjδ.and hgap).and
    (S.exists_move hm hcl hν hp hpN 0 (h 0 p hpN hp fun _ h ↦ h)))
  obtain ⟨β₀, hβ₀, hβB⟩ := S.toSetting.exists_point hj (max a₀ (max c₀ K₀))
  let Rel n a b a' b' := (∃ M ∈ ZFSet.omega.{u},
      Next V (Cnd V B A e Y) A B e R ν (Model.height V N) n a b M a' ∧
        ∀ y ∈ ZFSet.omega.{u}, b ∈ y → ZFSet.pair j y ∈ B → M ∈ y) ∧
    b ∈ b' ∧ ZFSet.pair j b' ∈ B ∧
    ∀ l ∈ j, (Model.height V N = l ∨ Model.height V N ∈ l) → ∀ x ∈ insert n n,
      ZFSet.pair l x ∈ σ → ∃ k ∈ ZFSet.omega.{u}, b ∈ k ∧ k ⊆ b' ∧ ZFSet.pair l k ∈ A ∧
        Free e a' k
  have hRel : DefinablePred V (fun ρ ↦ Rel (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    unfold Rel Next Move Keeps Total Ev; zfdef [hh, hfr]
  obtain ⟨f, hf, hff, a, b, ha0, hb0, hab, hstep⟩ :=
    partial_sequence hC hω hp (zfNat_mem_omega β₀) hRel
  have hmem i := ZFSet.pair_mem_prod.mp (hab i ▸ apply_mem_codomain hff (zfNat_mem_omega i))
  choose β hβ using fun i ↦ mem_omega_iff.mp (hmem i).2
  have hβ0 : β 0 = β₀ := zfNat_injective ((hβ 0).symm.trans hb0)
  -- the relation in terms of numbers
  have hrel i : Rel (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) →
      (∃ M : ℕ, Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat i) (a i)
        (zfNat (β i)) (zfNat M) (a (i + 1)) ∧
          ∀ y, β i < y → ZFSet.pair j (zfNat y) ∈ B → M < y) ∧ β i < β (i + 1) ∧
      ZFSet.pair j (zfNat (β (i + 1))) ∈ B ∧
      ∀ l ∈ j, (Model.height V N = l ∨ Model.height V N ∈ l) → ∀ x ≤ i,
        ZFSet.pair l (zfNat x) ∈ σ → ∃ k, β i < k ∧ k ≤ β (i + 1) ∧ ZFSet.pair l (zfNat k) ∈ A ∧
          Free e (a (i + 1)) (zfNat k) := by
    rintro ⟨⟨M, hM, hN, hy⟩, h₁, h₂, h₃⟩
    obtain ⟨M, rfl⟩ := mem_omega_iff.mp hM
    rw [hβ i] at hN hy h₁ h₃
    rw [hβ (i + 1)] at h₁ h₂ h₃
    refine ⟨⟨M, hN, fun y h h' ↦ zfNat_mem_iff.mp (hy _ (zfNat_mem_omega y)
      (zfNat_mem_iff.mpr h) h')⟩, zfNat_mem_iff.mp h₁, h₂, fun l hl hδl x hx hlx ↦ ?_⟩
    obtain ⟨k, hk, h₄, h₅, h₆⟩ := h₃ l hl hδl _ (show zfNat x ∈ zfNat (i + 1) from
      zfNat_mem_iff.mpr (by omega)) hlx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, zfNat_mem_iff.mp h₄, zfNat_subset_iff.mp h₅, h₆⟩
  let Inv i := a i ⊆ p ∧ ZFSet.pair j (zfNat (β i)) ∈ B ∧ β₀ ≤ β i ∧ i ≤ β i ∧
    (∃ c ≤ β i, ZFSet.pair (zfNat c) (a i) ∈ ν) ∧ ∃ s ∈ Cnd V B A e Y,
      Move V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat i) (a i) (zfNat (β i)) s
  have hmove i (hi : Inv i) : Rel (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) := by
    obtain ⟨h₁, h₂, h₃, h₄, ⟨c, hc, h₅⟩, h₆⟩ := hi
    refine hstep i ?_
    obtain ⟨M, hM, hgap⟩ := (ha₀ (β i) (by omega)).1.2 h₂
    obtain ⟨s, hs, hN⟩ := hM _ (show zfNat c ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      (a i) (hmem i).1 h₅ h₁ _ (show zfNat i ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      h₆
    have hpts : ∀ᶠ y : ℕ in Filter.atTop, ∀ x ∈ Finset.range (i + 1), ∀ l ∈ j,
        (Model.height V N = l ∨ Model.height V N ∈ l) → ZFSet.pair l (zfNat x) ∈ σ →
          ∃ k, β i < k ∧ k ≤ y ∧ ZFSet.pair l (zfNat k) ∈ A ∧ Free e s (zfNat k) := by
      refine (Filter.eventually_all_finset _).mpr fun x _ ↦ ?_
      by_cases hex : ∃ l ∈ j, (Model.height V N = l ∨ Model.height V N ∈ l) ∧
          ZFSet.pair l (zfNat x) ∈ σ
      · obtain ⟨l, hl, hδl, hlx⟩ := hex
        have hl1 : l ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hj hl
        obtain ⟨z, hz⟩ := Filter.eventually_atTop.mp ((S.row_mono hl1 hδl).and
          (ev_iff.mp (S.tower.2.1 l hl1)))
        obtain ⟨k, hk, hak, hkA⟩ := S.tower.2.2.2.1 l hl1 _
          (zfNat_mem_omega (max z (max M (β i + 1))))
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        have hak := zfNat_subset_iff.mp hak
        obtain ⟨g₁, g₂⟩ := hz k (by omega)
        filter_upwards [Filter.eventually_ge_atTop k] with y hy l' hl' _ hlx'
        obtain rfl := hσi l hl l' hl' _ (zfNat_mem_omega x) hlx hlx'
        exact ⟨k, by omega, hy, hkA, hN.2.1 _ hk (zfNat_subset_iff.mpr (by omega)) (g₁ (g₂ hkA))⟩
      · exact .of_forall fun y l hl hδl hlx ↦ (hex ⟨l, hl, hδl, hlx⟩).elim
    obtain ⟨z, hz⟩ := Filter.eventually_atTop.mp hpts
    obtain ⟨y, hy, hyB⟩ := S.toSetting.exists_point hj (max z (β i + 1))
    refine ⟨s, hs, zfNat y, zfNat_mem_omega _, ⟨_, zfNat_mem_omega M, ?_, fun y hyω hlt hyB ↦ ?_⟩,
      ?_, hyB, fun l hl hδl x hx hlx ↦ ?_⟩
    · rw [hβ i]; exact hN
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hyω
      rw [hβ i] at hlt
      exact zfNat_mem_iff.mpr (hgap y (zfNat_mem_iff.mp hlt) hyB)
    · rw [hβ i]; exact zfNat_mem_iff.mpr (by omega)
    · obtain ⟨x, hx, rfl⟩ := mem_zfNat_nat_iff.mp (show x ∈ zfNat (i + 1) from hx)
      obtain ⟨k, g₁, g₂, g₃⟩ := hz y (by omega) x (Finset.mem_range.mpr (zfNat_mem_iff.mp hx))
        l hl hδl hlx
      rw [hβ i]
      exact ⟨_, zfNat_mem_omega k, zfNat_mem_iff.mpr g₁, zfNat_subset_iff.mpr g₂, g₃⟩
  have hinv i : Inv i := by
    induction i with
    | zero =>
      unfold Inv
      rw [hβ0, ha0]
      obtain ⟨⟨h₁, -⟩, h₂⟩ := ha₀ β₀ (by omega)
      exact ⟨fun _ h ↦ h, hβB, le_rfl, Nat.zero_le _, ⟨c₀, by omega, hcp⟩, h₂ (h₁ hβB)⟩
    | succ i ih =>
      obtain ⟨⟨M, ⟨hmv, -, ⟨c, hc, h₄⟩, h₅⟩, hgap⟩, hlt, hB', -⟩ := hrel i (hmove i ih)
      obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp hc
      have hc := zfNat_mem_iff.mp hc
      obtain ⟨g₁, g₂, g₃, g₄, -, -⟩ := ih
      have hM := hgap _ hlt hB'
      exact ⟨fun _ h ↦ g₁ (hmv.1.1 h), hB', by omega, by omega, ⟨c, by omega, h₄⟩,
        h₅ _ (zfNat_mem_omega _) (zfNat_subset_iff.mpr hM.le) ((ha₀ _ (by omega)).1.1 hB')⟩
  refine ⟨j, hj, hδj, f, hf, a, β, ha0, by omega, strictMono_nat_of_lt_succ fun i ↦
    (hrel i (hmove i (hinv i))).2.1, fun i x ↦ ?_, fun k hk ↦ (ha₀ k (by omega)).1.1,
    fun l hl hδl ↦ ?_, fun i ↦ ⟨(hmem i).1, (hrel i (hmove i (hinv i))).1⟩⟩
  · have hfi : ZFSet.pair (zfNat i) (ZFSet.pair (a i) (b i)) ∈ f := hab i ▸ pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
    constructor
    · rintro ⟨y, -, hy⟩
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ hy hfi)).1
    · rintro rfl
      exact ⟨_, (hmem i).2, hfi⟩
  · obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hσf hl)
    have hln : ZFSet.pair l (zfNat n) ∈ σ := hn ▸ pair_apply_mem (isFunction_of_isFunc hσf)
      ((dom_eq_of_isFunc hσf).symm ▸ hl)
    exact ⟨n, fun i hi ↦ (hrel i (hmove i (hinv i))).2.2.2 l hl hδl n hi hln⟩

/-- The intersection of the conditions of the construction is a condition. -/
private theorem limit_mem {j : ZFSet.{u}} (hj : j ∈ aleph1In V) (hδ : δ ∈ aleph1In V)
    {a : ℕ → ZFSet.{u}} {b : ℕ → ℕ} (hqV : q ∈ V)
    (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ i, s ∈ a i) (ha : ∀ i, a i ∈ Cnd V B A e Y)
    (hanti : Antitone a) (hb : StrictMono b)
    (hkeep : ∀ i, Keeps e (a i) (a (i + 1)) (zfNat (b i)))
    (hfree : ∀ i, ∀ k : ℕ, b i < k → ZFSet.pair j (zfNat k) ∈ B → Free e (a (i + 1)) (zfNat k))
    (hone : ∀ i, ∀ k : ℕ, b i < k → ZFSet.pair δ (zfNat k) ∈ B →
      ¬Has e (a (i + 1)) (zfNat k) (zfNat 1))
    (hdec : ∀ l ∈ δ, ∃ i, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A →
      ¬Free e (a i) (zfNat k))
    (hpts : ∀ l ∈ j, (δ = l ∨ δ ∈ l) → ∃ n : ℕ, ∀ i, n ≤ i →
      ∃ k, b i < k ∧ k ≤ b (i + 1) ∧ ZFSet.pair l (zfNat k) ∈ A ∧ Free e (a (i + 1)) (zfNat k)) :
    q ∈ Cnd V B A e Y := by
  have ho := isOrdinal_aleph1In (M := V)
  have hqa i : q ⊆ a i := fun s hs ↦ ((hq s).mp hs).2 i
  have hhas {k c} (h : Has e q k c) : ∃ i, Has e (a i) k c := by
    obtain ⟨s, hs, hse, hn⟩ := h
    by_contra! h
    exact hn ((hq s).mpr ⟨hs, fun i ↦ by_contra fun hi ↦ h i ⟨s, hs, hse, hi⟩⟩)
  have hboth k (hk : k ∈ ZFSet.omega) : ¬(Has e q k ∅ ∧ Has e q k (zfNat 1)) := by
    rintro ⟨h₀, h₁⟩
    obtain ⟨i, h₀⟩ := hhas h₀
    obtain ⟨i', h₁⟩ := hhas h₁
    exact S.single (ha (max i i')) hk (h₀.mono (hanti (le_max_left _ _)))
      (h₁.mono (hanti (le_max_right _ _)))
  -- free places up to `b i` remain free
  have hstay i (k : ℕ) (hk : k ≤ b i) (hf : Free e (a i) (zfNat k)) (i') (hi : i ≤ i') :
      Free e (a i') (zfNat k) := by
    induction i', hi using Nat.le_induction with
    | base => exact hf
    | succ i' hi ih =>
      exact hkeep i' _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr (hk.trans (hb.monotone hi))) ih
  have hqfree i (k : ℕ) (hk : k ≤ b i) (hf : Free e (a i) (zfNat k)) : Free e q (zfNat k) := by
    intro c hc h
    obtain ⟨i', h⟩ := hhas h
    exact hstay i k hk hf _ (le_max_left i i') c hc (h.mono (hanti (le_max_right i i')))
  have hint (k : ℕ) (hk : b 0 < k) : ∃ i, b i < k ∧ k ≤ b (i + 1) := by
    have hex : ∃ i, k ≤ b i := ⟨k, hb.le_apply⟩
    classical
    have hs := Nat.find_spec hex
    rcases hi : Nat.find hex with _ | i
    · rw [hi] at hs; omega
    · rw [hi] at hs
      exact ⟨i, not_le.mp (Nat.find_min hex (by omega)), hs⟩
  have hjfree (k : ℕ) (hk : b 0 < k) (hkB : ZFSet.pair j (zfNat k) ∈ B) :
      Free e q (zfNat k) := by
    obtain ⟨i, h₁, h₂⟩ := hint k hk
    exact hqfree (i + 1) k h₂ (hfree i k h₁ hkB)
  have hqone (k : ℕ) (hk : b 0 < k) (hkB : ZFSet.pair δ (zfNat k) ∈ B) :
      ¬Has e q (zfNat k) (zfNat 1) := by
    intro h
    obtain ⟨i, h₁, h₂⟩ := hint k hk
    by_cases hf : Free e (a (i + 1)) (zfNat k)
    · exact hqfree (i + 1) k h₂ hf _ one_mem_two h
    · exact hboth _ (zfNat_mem_omega k)
        ⟨((not_free.mp hf).resolve_right (hone i k h₁ hkB)).mono (hqa _), h⟩
  refine S.mem_iff.mpr ⟨hqV, fun s hs ↦ ((hq s).mp hs).1, fun s hs hn ↦ ?_, hboth,
    ⟨j, hj, ev_iff.mpr (Filter.eventually_atTop.mpr ⟨b 0 + 1, fun k hk ↦ hjfree k hk⟩)⟩,
    fun l hl ↦ ?_⟩
  · obtain ⟨i, hi⟩ : ∃ i, s ∉ a i := by
      by_contra! h
      exact hn ((hq s).mpr ⟨hs, h⟩)
    exact (S.mem_iff.mp (ha i)).2.2.1 s hs hi
  rcases (ho.mem hl).mem_trichotomous (ho.mem hj) with hlj | hlj
  · rcases (ho.mem hl).mem_trichotomous (ho.mem hδ) with hlδ | hlδ
    · obtain ⟨i, hi⟩ := hdec l hlδ
      refine ⟨fun hy ↦ ev_iff.mpr ?_, fun hy ↦ fr_iff.mpr ?_⟩
      · filter_upwards [hi, S.no_ones (ha i) hl hy] with k h₁ h₂ hkA h
        exact hboth _ (zfNat_mem_omega k)
          ⟨((not_free.mp (h₁ hkA)).resolve_right (h₂ hkA)).mono (hqa i), h⟩
      · refine ((S.not_zeros (ha i) hl hy).and_eventually hi).mono fun k ⟨⟨hkA, h₁⟩, h₂⟩ ↦
          ⟨hkA, fun h ↦ ?_⟩
        exact hboth _ (zfNat_mem_omega k)
          ⟨h, ((not_free.mp (h₂ hkA)).resolve_left h₁).mono (hqa i)⟩
    · replace hlδ : δ = l ∨ δ ∈ l := hlδ.imp_left Eq.symm
      refine ⟨fun hy ↦ ev_iff.mpr ?_, fun hy ↦ fr_iff.mpr (Filter.frequently_atTop.mpr fun m ↦ ?_)⟩
      · filter_upwards [S.row_mono hl hlδ, ev_iff.mp (S.tower.2.1 l hl),
          Filter.eventually_gt_atTop (b 0)] with k h₁ h₂ hk hkA
        exact hqone k hk (h₁ (h₂ hkA))
      · obtain ⟨n, hn⟩ := hpts l hlj hlδ
        obtain ⟨k, h₁, h₂, h₃, h₄⟩ := hn (max n m) (le_max_left _ _)
        have := hb.le_apply (x := max n m)
        exact ⟨k, by omega, h₃, hqfree _ k h₂ h₄ _ empty_mem_two⟩
  · replace hlj : j = l ∨ j ∈ l := hlj.imp_left Eq.symm
    have key : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → Free e q (zfNat k) := by
      filter_upwards [S.row_mono hl hlj, ev_iff.mp (S.tower.2.1 l hl),
        Filter.eventually_gt_atTop (b 0)] with k h₁ h₂ hk hkA
      exact hjfree k hk (h₁ (h₂ hkA))
    refine ⟨fun _ ↦ ev_iff.mpr (key.mono fun k h hkA ↦ h hkA _ one_mem_two), fun _ ↦ fr_iff.mpr
      (((fr_iff (P := fun k ↦ ZFSet.pair l k ∈ A)).mp (S.tower.2.2.2.1 l hl)).and_eventually key
        |>.mono fun k ⟨h, h'⟩ ↦ ⟨h, h' h _ empty_mem_two⟩)⟩

/-- **Fusion.** Countably many requirements which can be met by means of relations in the submodel
can be met by a single condition `q`: for each `n` there are a number `m` and a condition `r` of the
submodel, weaker than `q`, such that every extension of `r` defined up to `m` meets the `n`-th
requirement. New values can be avoided up to a given number. -/
theorem fusion (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e) (hR : R ∈ V)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ Cnd V B A e Y → r ⊆ p →
      Meets N (Cnd V B A e Y) e R (zfNat n) r) (K₀ : ℕ) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ Keeps e p q (zfNat K₀) ∧ ∀ n : ℕ, ∃ m : ℕ,
      ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ q ⊆ r ∧ r ⊆ p ∧
        ∀ s ∈ Cnd V B A e Y, s ⊆ r → Total e s (zfNat m) → ZFSet.pair (zfNat n) s ∈ R := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  have hνN {c x} (h : ZFSet.pair c x ∈ ν) : x ∈ N := (ZFSet.pair_mem_prod.mp (hν.1.1 h)).2
  obtain ⟨j, hj, -, f, hf, a, b, ha0, hb0, hb, haf, hrow, hpts, hrun⟩ :=
    S.exists_run hm hcl hν hνV hR hp hpN h K₀
  choose ha M hN hgap using hrun
  have hanti : Antitone a := antitone_nat_of_succ_le fun i ↦ (hN i).1.1.1
  let P s := ∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ Cnd V B A e Y, ∀ y ∈ ZFSet.omega.{u},
    ZFSet.pair i (ZFSet.pair x y) ∈ f → s ∈ x
  have hq s : s ∈ ZFSet.sep P rndBinSeqs.{u} ↔ s ∈ rndBinSeqs.{u} ∧ ∀ i, s ∈ a i := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h i ↦ ?_,
      fun h i hi x hx y hy hf ↦ ?_⟩)
    · obtain ⟨y, hy, hyf⟩ := (haf i (a i)).mpr rfl
      exact h _ (zfNat_mem_omega i) _ (ha i) y hy hyf
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact (haf i x).mp ⟨y, hy, hf⟩ ▸ h i
  have hqV : ZFSet.sep P rndBinSeqs.{u} ∈ V :=
    sep_mem_of_definable (by unfold P; zfdef) rndBinSeqs_mem
  have hqa i : ZFSet.sep P rndBinSeqs.{u} ⊆ a i := fun s hs ↦ ((hq s).mp hs).2 i
  have hdec : ∀ l ∈ Model.height V N, ∃ i, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A → ¬Free e (a i) (zfNat k) := by
    intro l hl
    obtain ⟨hlN, hl1⟩ := ZFSet.mem_inter.mp hl
    obtain ⟨n, hn, hnl⟩ := hν.2 l hlN
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n+1, ev_iff.mp ((hN n).1.2.1 l hl1 hnl)⟩
  have hkeep i := (hN i).1.1.2.1
  refine ⟨_, S.limit_mem hj hm.height_mem hqV hq ha hanti hb hkeep (fun i k hk hkB ↦ ?_)
    (fun i k hk hkB ↦ (hN i).1.2.2.1 _ (zfNat_mem_omega k) (zfNat_mem_iff.mpr hk) hkB) hdec hpts,
    ha0 ▸ hqa 0, fun k hk hkK hf c hc hh ↦ ?_, fun n ↦ ?_⟩
  · have := hb.monotone (Nat.zero_le i)
    exact (hN i).2.1 _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr (hgap i k hk hkB).le)
      (hrow k (by omega) hkB)
  · obtain ⟨s, hs, hse, hn⟩ := hh
    refine hn ((hq s).mpr ⟨hs, fun i ↦ by_contra fun hi ↦ ?_⟩)
    have hfi : Free e (a i) k := by
      clear hi
      induction i with
      | zero => exact ha0 ▸ hf
      | succ i ih =>
        exact hkeep i k hk (fun _ h ↦ zfNat_subset_iff.mpr
          (hb0.trans (hb.monotone (Nat.zero_le i))) (hkK h)) ih
    exact hfi c hc ⟨s, hs, hse, hi⟩
  · obtain ⟨c, -, hc⟩ := (hN n).2.2.1
    exact ⟨b n, _, hνN hc, ha (n + 1), hqa _, ha0 ▸ hanti (Nat.zero_le _), (hN n).1.1.2.2⟩

end Setting

end TopologyByExample.Forcing.OneSidedCoding
