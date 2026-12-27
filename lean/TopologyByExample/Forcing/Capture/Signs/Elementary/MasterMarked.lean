/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Distinguished
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.DependentChoice
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Boolean.Elementary.Size
import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Model.ListSets
import TopologyByExample.Forcing.Souslin.TreeSize

/-!
# Master conditions in the marked preparation order

Inside any `CountableElemModel M θ K₀` containing `prep hD true`, `distinguished hD`,
and `assignments M D true`, every condition `a₀ ∈ (prep hD true).P ∩ K₀` extends to
a marked pair `(a*, t*)` such that:
- `t* ∈ a*` and `dom t* = D ∩ K₀`,
- `a*` is `(K₀, prep hD true)`-generic (`IsNGenericIn`), and
- `(a*, t*)` meets every dense subset of `distinguished hD` belonging to `K₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel Elementary CapturePatterns CaptureWide

/-- `overlay s {pair i ∅}` extends a marked assignment `s` at one new coordinate `i ∈ D`. -/
private theorem extend_one_coord {V : Set ZFSet.{u}} [TransitiveModel V]
    {D a s i : ZFSet.{u}} (hD : D ∈ V) (h : Marked hD a s true) (hi : i ∈ D) :
    ∃ s' ∈ assignments V D true, Marked hD a s' true ∧ s ⊆ s' ∧ i ∈ dom s' := by
  by_cases hid : i ∈ dom s
  · exact ⟨s, h.assignment, h, fun _ hz ↦ hz, hid⟩
  · have hiV : i ∈ V := trans hD hi
    have h0L : (∅ : ZFSet.{u}) ∈ letters V true :=
      show (∅ : ZFSet.{u}) ∈ aleph1In V from
        isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In
    have hsm : ({ZFSet.pair i ∅} : ZFSet.{u}) ∈ V := singleton_mem (pair_mem hiV (empty_mem V))
    have hsing : ({ZFSet.pair i ∅} : ZFSet.{u}) ∈ assignments V D true :=
      (mem_assignments hD).mpr ⟨hsm,
        fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ ZFSet.pair_mem_prod.mpr ⟨hi, h0L⟩,
        ⟨fun _ hz ↦ ⟨i, ∅, ZFSet.mem_singleton.mp hz⟩,
          fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
            (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩,
        hasInjectionIn_trans (dom_mem hsm) omega_mem omega_mem
          (isCountableIn_of_finite (dom_mem hsm)
            ((Set.finite_singleton i).subset fun _ hx ↦
              (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp (mem_dom.mp hx).choose_spec)).1))
          (hasInjectionIn_refl omega_mem)⟩
    have hcoh : ∀ v ∈ a, Coherent (overlay s {ZFSet.pair i ∅}) v := fun v hv ↦
      ((h.coherent v hv).insert i).subset fun k ⟨x, y, hx, hy, hne⟩ ↦ by
        by_cases hki : k = i
        · rw [hki]; exact Set.mem_insert i _
        · rcases pair_mem_overlay.mp hx with h1 | ⟨h1, _⟩
          · exact (hki (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).1).elim
          · exact Set.mem_insert_of_mem i ⟨x, y, h1, hy, hne⟩
    have hsSub : s ⊆ overlay s {ZFSet.pair i ∅} := fun z hz ↦ by
      obtain ⟨k, y, rfl⟩ := ((mem_assignments hD).mp h.assignment).2.2.1.1 z hz
      exact pair_mem_overlay.mpr (.inr ⟨hz, fun hd ↦ by
        obtain ⟨y', hy'⟩ := mem_dom.mp hd
        exact hid ((ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy')).1 ▸ mem_dom.mpr ⟨y, hz⟩)⟩)
    refine ⟨overlay s {ZFSet.pair i ∅}, overlay_assignment hD h.assignment hsing,
      ⟨h.family, overlay_assignment hD h.assignment hsing,
        fun v hv _ hx ↦ by rw [dom_overlay]; exact ZFSet.mem_union.mpr (.inl (h.covers v hv hx)),
        hcoh⟩, hsSub, ?_⟩
    rw [dom_overlay]
    exact ZFSet.mem_union.mpr (.inr (mem_dom.mpr ⟨∅, ZFSet.mem_singleton.mpr rfl⟩))

private theorem dom_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {θ K s : ZFSet.{u}}
    (hK : ElemModel V θ K) (hsK : s ∈ K) (hfn : IsFunction s) : dom s ∈ K := by
  have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ 0, ∃ pr ∈ ρ 1, ∃ u ∈ pr, ∃ y ∈ u, pr = ZFSet.pair x y) ∧
      ∀ pr ∈ ρ 1, ∃ x ∈ ρ 0, ∃ u ∈ pr, ∃ y ∈ u, pr = ZFSet.pair x y := by pure_delta0
  obtain ⟨d, hdK, heq⟩ := hK.find hD [s] (by simp [hsK]) (P := fun d ↦ d = dom s)
    (fun d _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      constructor
      · rintro ⟨h1, h2⟩; ext x; constructor
        · intro hx; obtain ⟨_, hp, _, _, y, _, e⟩ := h1 x hx; exact mem_dom.mpr ⟨y, e ▸ hp⟩
        · intro hx; obtain ⟨y, hy⟩ := mem_dom.mp hx
          obtain ⟨a, ha, _, _, b, _, e⟩ := h2 _ hy
          exact (ZFSet.pair_inj.mp e).1 ▸ ha
      · rintro rfl
        exact ⟨fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx
            ⟨_, hy, {x, y}, ZFSet.mem_pair.mpr (.inr rfl), y,
              ZFSet.mem_pair.mpr (.inr rfl), rfl⟩,
          fun _ hp ↦ let ⟨a, b, e⟩ := hfn.1 _ hp
            ⟨a, mem_dom.mpr ⟨b, e ▸ hp⟩, {a, b}, e ▸ ZFSet.mem_pair.mpr (.inr rfl), b,
              ZFSet.mem_pair.mpr (.inr rfl), e⟩⟩)
    ⟨dom s, hK.toHThetaSize.subset (dom_mem (hK.inside hsK))
      (hK.toHThetaSize.sUnion (hK.toHThetaSize.sUnion (hK.member hsK)))
      (fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx
        ZFSet.mem_sUnion.mpr ⟨{x}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x y, hy,
          ZFSet.mem_pair.mpr (.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩), rfl⟩
  exact heq ▸ hdK

/-- One step of the master-condition construction: add `z ∈ D` to the domain and meet dense `z`. -/
private theorem master_marked_step {M : Set ZFSet.{u}} [TransitiveModel M]
    {D θ K₀ x z : ZFSet.{u}} (hD : D ∈ M) (hK₀ : CountableElemModel M θ K₀)
    (hMK : (distinguished hD).P ∈ K₀) (hMLK : (distinguished hD).le ∈ K₀)
    (hx : x ∈ (distinguished hD).P) (hxK : x ∈ K₀) (hzK : z ∈ K₀) :
    ∃ y ∈ (distinguished hD).P, y ∈ K₀ ∧ (distinguished hD).Le y x ∧
      (z ∈ D → ∃ a s, y = ZFSet.pair a s ∧ z ∈ dom s) ∧
      (z ⊆ (distinguished hD).P → (distinguished hD).IsDense z → y ∈ z) := by
  obtain ⟨a, s, rfl, hma⟩ := marked_cases hx
  have hstep1 : ∃ y₁ ∈ K₀, y₁ ∈ (distinguished hD).P ∧
      (distinguished hD).Le y₁ (ZFSet.pair a s) ∧
      (z ∈ D → ∃ a' s', y₁ = ZFSet.pair a' s' ∧ z ∈ dom s') := by
    by_cases hzD : z ∈ D
    · obtain ⟨s', -, hms', hs's, hzs'⟩ := extend_one_coord hD hma hzD
      have hD' : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3 ∧
          ∃ u ∈ ρ 0, ∃ a' ∈ u, ∃ v ∈ ρ 0, ∃ s' ∈ v, ρ 0 = ZFSet.pair a' s' ∧
            ∃ pr ∈ s', ∃ w ∈ pr, ∃ b ∈ w, pr = ZFSet.pair (ρ 4) b := by pure_delta0
      obtain ⟨y₁, hy₁K, hy₁M, hy₁L, _, _, a', _, _, _, s₁, _, he₁, pr, hpr, _, _, b, _,
        hprE⟩ := hK₀.find hD'
        [(distinguished hD).P, ZFSet.pair a s, (distinguished hD).le, z]
        (by simp [hMK, hxK, hMLK, hzK])
        (P := fun y ↦ y ∈ (distinguished hD).P ∧
          (distinguished hD).Le y (ZFSet.pair a s) ∧
          ∃ u ∈ y, ∃ a' ∈ u, ∃ v ∈ y, ∃ s' ∈ v, y = ZFSet.pair a' s' ∧
            ∃ pr ∈ s', ∃ w ∈ pr, ∃ b ∈ w, pr = ZFSet.pair z b)
        (fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]; rfl)
        (let ⟨b, hb⟩ := mem_dom.mp hzs'
         ⟨ZFSet.pair a s', hK₀.down (hK₀.member hMK) (mem_marked.mpr hms'),
          mem_marked.mpr hms', (marked_le hms' hma).mpr ⟨fun _ h ↦ h, hs's⟩,
          {a}, ZFSet.mem_pair.mpr (.inl rfl), a, ZFSet.mem_singleton.mpr rfl,
          {a, s'}, ZFSet.mem_pair.mpr (.inr rfl), s', ZFSet.mem_pair.mpr (.inr rfl), rfl,
          ZFSet.pair z b, hb, {z, b}, ZFSet.mem_pair.mpr (.inr rfl),
          b, ZFSet.mem_pair.mpr (.inr rfl), rfl⟩)
      exact ⟨y₁, hy₁K, hy₁M, hy₁L, fun _ ↦ ⟨a', s₁, he₁, mem_dom.mpr ⟨b, hprE ▸ hpr⟩⟩⟩
    · exact ⟨ZFSet.pair a s, hxK, hx, (distinguished hD).le_refl _ hx,
        fun h ↦ (hzD h).elim⟩
  obtain ⟨y₁, hy₁K, hy₁M, hy₁L, hy₁D⟩ := hstep1
  have hstep2 : ∃ y₂ ∈ K₀, y₂ ∈ (distinguished hD).P ∧ (distinguished hD).Le y₂ y₁ ∧
      (z ⊆ (distinguished hD).P → (distinguished hD).IsDense z → y₂ ∈ z) := by
    by_cases hzd : z ⊆ (distinguished hD).P ∧ (distinguished hD).IsDense z
    · have hD'' : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3 := by pure_delta0
      obtain ⟨y₀, hy₀z, hy₀L⟩ := hzd.2 y₁ hy₁M
      obtain ⟨y₂, hy₂K, hy₂z, hy₂L⟩ := hK₀.find hD'' [z, y₁, (distinguished hD).le]
        (by simp [hzK, hy₁K, hMLK])
        (P := fun y ↦ y ∈ z ∧ (distinguished hD).Le y y₁)
        (fun _ _ ↦ by simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]; rfl)
        ⟨y₀, hK₀.down (hK₀.member hzK) hy₀z, hy₀z, hy₀L⟩
      exact ⟨y₂, hy₂K, hzd.1 hy₂z, hy₂L, fun _ _ ↦ hy₂z⟩
    · exact ⟨y₁, hy₁K, hy₁M, (distinguished hD).le_refl _ hy₁M,
        fun h1 h2 ↦ (hzd ⟨h1, h2⟩).elim⟩
  obtain ⟨y₂, hy₂K, hy₂M, hy₂L, hy₂z⟩ := hstep2
  refine ⟨y₂, hy₂M, hy₂K, hy₂L.trans hy₁L, fun hzD ↦ ?_, hy₂z⟩
  obtain ⟨a', s', he1, hz1⟩ := hy₁D hzD
  obtain ⟨a₂, s₂, rfl, hm₂⟩ := marked_cases hy₂M
  obtain ⟨_, hs12⟩ := ((mem_marked.mp (he1 ▸ hy₁M)).le_iff hm₂).mp
    (distinguished_le.mp (he1 ▸ hy₂L)).2.2
  exact ⟨a₂, s₂, rfl, let ⟨v, hv⟩ := mem_dom.mp hz1; mem_dom.mpr ⟨v, hs12 hv⟩⟩

/-- `K₀` contains a master condition `(a*, t*)` for `prep hD true` and `distinguished hD`
with `t* ∈ a*` and `dom t* = D ∩ K₀`. -/
theorem exists_master_marked {M : Set ZFSet.{u}} [TransitiveModel M]
    {D θ K₀ a₀ : ZFSet.{u}} (hD : D ∈ M) (hK₀ : CountableElemModel M θ K₀)
    (hMK : (distinguished hD).P ∈ K₀) (hMLK : (distinguished hD).le ∈ K₀)
    (ha₀P : a₀ ∈ (prep hD true).P) (ha₀K : a₀ ∈ K₀) :
    ∃ a t : ZFSet.{u}, Marked hD a t true ∧ t ∈ a ∧
      (prep hD true).Le a a₀ ∧
      dom t = D ∩ K₀ ∧
      IsNGenericIn M (prep hD true) K₀ a ∧
      ∀ E ∈ K₀, (distinguished hD).IsDense E →
        ∃ p ∈ E, p ∈ K₀ ∧ (distinguished hD).Le (ZFSet.pair a t) p := by
  have h1D0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 := by pure_delta0
  obtain ⟨s₀, hs₀K, hs₀M⟩ := hK₀.find h1D0 [a₀, (distinguished hD).P] (by simp [ha₀K, hMK])
    (P := fun s ↦ Marked hD a₀ s true)
    (fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact mem_marked)
    (let ⟨s, hs⟩ := exists_mark ha₀P
     ⟨s, hK₀.down (hK₀.down (hK₀.down (hK₀.member hMK) (mem_marked.mpr hs))
       (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), hs⟩)
  obtain ⟨e, heM, heI⟩ := hK₀.countable
  have hM_mem := (distinguished hD).P_mem
  let Step (n x y : ZFSet.{u}) : Prop :=
    (x ∈ K₀ → y ∈ K₀) ∧ (distinguished hD).Le y x ∧
    (x ∈ K₀ → ∀ z ∈ K₀, apply e z = n →
      (z ∈ D → ∃ a s, y = ZFSet.pair a s ∧ z ∈ dom s) ∧
      (z ⊆ (distinguished hD).P → (distinguished hD).IsDense z → y ∈ z))
  have hStepDef : Definable3 M Step := by
    have hD1 : Definable3 M fun _ x y ↦
        (x ∈ K₀ → y ∈ K₀) ∧ ZFSet.pair y x ∈ (distinguished hD).le := by
      have hKM := hK₀.internal; have hLM := (distinguished hD).le_mem; zfdef
    have hD2 : Definable3 M fun n x y ↦
        x ∈ K₀ → ∀ z ∈ K₀, apply e z = n →
          (z ∈ D → ∃ a ∈ M, ∃ s ∈ M, y = ZFSet.pair a s ∧ z ∈ dom s) ∧
          (z ⊆ (distinguished hD).P →
            (∀ p ∈ (distinguished hD).P, ∃ q ∈ z, ZFSet.pair q p ∈ (distinguished hD).le) →
              y ∈ z) := by
      have hKM := hK₀.internal; have hLM := (distinguished hD).le_mem
      zfdef
    exact (hD1.and hD2).of_iff fun ρ hρ ↦ by
      have hpair_mem {a s : ZFSet.{u}} (he : ρ 2 = ZFSet.pair a s) : a ∈ M ∧ s ∈ M := by
        have hpr : ZFSet.pair a s ∈ M := he ▸ hρ 2
        have h1 : ({a} : ZFSet.{u}) ∈ M :=
          TransitiveModel.trans hpr (ZFSet.mem_pair.mpr (.inl rfl))
        have h2 : ({a, s} : ZFSet.{u}) ∈ M :=
          TransitiveModel.trans hpr (ZFSet.mem_pair.mpr (.inr rfl))
        exact ⟨TransitiveModel.trans h1 (ZFSet.mem_singleton.mpr rfl),
          TransitiveModel.trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩
      change ((ρ 1 ∈ K₀ → ρ 2 ∈ K₀) ∧ (distinguished hD).Le (ρ 2) (ρ 1)) ∧
        (ρ 1 ∈ K₀ → ∀ z ∈ K₀, apply e z = ρ 0 →
          (z ∈ D → ∃ a ∈ M, ∃ s ∈ M, ρ 2 = ZFSet.pair a s ∧ z ∈ dom s) ∧
          (z ⊆ (distinguished hD).P → (distinguished hD).IsDense z → ρ 2 ∈ z)) ↔
        Step (ρ 0) (ρ 1) (ρ 2)
      refine and_assoc.trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦
        imp_congr_right fun _ ↦ forall_congr' fun z ↦ imp_congr_right fun _ ↦
          imp_congr_right fun _ ↦ and_congr_left fun _ ↦ imp_congr_right fun _ ↦
            ⟨fun ⟨a, _, s, _, h⟩ ↦ ⟨a, s, h⟩, fun ⟨a, s, he, hd⟩ ↦
              let ⟨haM, hsM⟩ := hpair_mem he; ⟨a, haM, s, hsM, he, hd⟩⟩)
  obtain ⟨f, hfM, hfF, hf0, hfStep⟩ := exists_sequence_of_definable hM_mem
    (mem_marked.mpr hs₀M) hStepDef fun n _ x hx ↦ by
      by_cases hxK : x ∈ K₀
      · by_cases hex : ∃ z ∈ K₀, apply e z = n
        · obtain ⟨z, hzK, rfl⟩ := hex
          obtain ⟨y₂, hy₂M, hy₂K, hy₂L, hy₂D, hy₂z⟩ :=
            master_marked_step hD hK₀ hMK hMLK hx hxK hzK
          refine ⟨y₂, hy₂M, fun _ ↦ hy₂K, hy₂L, fun _ w hwK heq ↦ ?_⟩
          obtain rfl := heI.apply_inj hwK hzK heq
          exact ⟨hy₂D, hy₂z⟩
        · exact ⟨x, hx, fun _ ↦ hxK, (distinguished hD).le_refl _ hx,
            fun _ w hwK heq ↦ (hex ⟨w, hwK, heq⟩).elim⟩
      · exact ⟨x, hx, fun h ↦ (hxK h).elim, (distinguished hD).le_refl _ hx,
          fun h ↦ (hxK h).elim⟩
  let C := ran f
  have hCM : C ∈ M := ran_mem hfM
  have hCsub : C ⊆ marked hD true := fun _ hp ↦
    let ⟨_, hn⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hfF.1 hn)).2
  have hCcnt : IsCountableIn M C :=
    isCountableIn_ran omega_mem isCountableIn_omega hfM hfF
  have hClin : ∀ x ∈ C, ∀ y ∈ C,
      (pairOrder hD true).Le x y ∨ (pairOrder hD true).Le y x := by
    have hdesc {m n : ℕ} (hmn : m ≤ n) :
        (distinguished hD).Le (apply f (zfNat n)) (apply f (zfNat m)) := by
      induction n, hmn using Nat.le_induction with
      | base => exact (distinguished hD).le_refl _ (apply_mem_codomain hfF (zfNat_mem_omega m))
      | succ n _ ih => exact (hfStep _ (zfNat_mem_omega n)).2.1.trans ih
    intro x hx y hy
    obtain ⟨mx, hmx⟩ := mem_ran.mp hx; obtain ⟨my, hmy⟩ := mem_ran.mp hy
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hmx)).1
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hmy)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) hmx,
        ← apply_eq_of_mem (isFunction_of_isFunc hfF) hmy]
    rcases le_total i j with hij | hji
    · exact .inr (distinguished_le.mp (hdesc hij)).2.2
    · exact .inl (distinguished_le.mp (hdesc hji)).2.2
  have hchain : MarkedChain hD C true :=
    ⟨(TreePoset.mem_ctbl (marked_mem hD true)).mpr ⟨hCM, hCsub, hCcnt⟩, hClin⟩
  let aInf := ZFSet.sUnion (dom C); let t := ZFSet.sUnion (ran C)
  let a := insert t aInf
  have hlim := hchain.limit
  have hma : Marked hD a t true := ⟨hlim.insert.mem_left, hlim.assignment,
    fun v hv ↦ (ZFSet.mem_insert_iff.mp hv).elim (fun h ↦ h ▸ fun _ h ↦ h) (hlim.covers v),
    fun v hv ↦ (ZFSet.mem_insert_iff.mp hv).elim
      (fun h ↦ by
        rw [h]; exact coherent_self ((mem_assignments hD).mp hlim.assignment).2.2.1)
      (hlim.coherent v)⟩
  have hle_C {p} (hp : p ∈ C) : (distinguished hD).Le (ZFSet.pair a t) p := by
    obtain ⟨b, s, rfl, hmb⟩ := marked_cases (hCsub hp)
    have h1 := (hmb.le_iff hlim).mp (hchain.limit_le hp)
    exact distinguished_le.mpr ⟨mem_marked.mpr hma, hCsub hp,
      (hmb.le_iff hma).mpr ⟨fun _ hz ↦ ZFSet.mem_insert_of_mem _ (h1.1 hz), h1.2⟩⟩
  have hf_mem_K (n : ℕ) : apply f (zfNat n) ∈ K₀ := by
    induction n with
    | zero => change apply f ∅ ∈ K₀; rw [hf0]; exact hK₀.pair ha₀K hs₀K
    | succ n ih => exact (hfStep (zfNat n) (zfNat_mem_omega n)).1 ih
  have hmeet_D (E : ZFSet.{u}) (hEK : E ∈ K₀) (hED : (distinguished hD).IsDense E) :
      ∃ p ∈ E, p ∈ K₀ ∧ (distinguished hD).Le (ZFSet.pair a t) p := by
    let E' := ZFSet.sep (· ∈ E) (distinguished hD).P
    have hE'K : E' ∈ K₀ := hK₀.sep (PureDelta0.mem 0 1) [E] (by simp [hEK]) hMK fun _ _ ↦ Iff.rfl
    have hE'D : (distinguished hD).IsDense E' := fun p hp ↦
      let ⟨q, hq, hqp⟩ := hED p hp; ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, hq⟩, hqp⟩
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain heI.1 hE'K)
    have hh := (hfStep (zfNat n) (zfNat_mem_omega n)).2.2 (hf_mem_K n) E' hE'K hn
    have hmem : apply f (zfNat (n + 1)) ∈ E' := hh.2 ZFSet.sep_subset hE'D
    exact ⟨apply f (zfNat (n + 1)), (ZFSet.mem_sep.mp hmem).2, hf_mem_K (n + 1),
      hle_C (mem_ran.mpr ⟨zfNat (n + 1), pair_apply_mem_of_isFunc hfF (zfNat_mem_omega (n + 1))⟩)⟩
  have hdom_t : dom t = D ∩ K₀ := ZFSet.ext fun i ↦ by
    rw [mem_dom, ZFSet.mem_inter]
    constructor
    · rintro ⟨v, hv⟩
      obtain ⟨s, hs, hsv⟩ := ZFSet.mem_sUnion.mp hv
      obtain ⟨b, hbs⟩ := mem_ran.mp hs
      obtain ⟨k, hk⟩ := mem_ran.mp hbs
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hk)).1
      have hfn : apply f (zfNat n) = ZFSet.pair b s :=
        apply_eq_of_mem (isFunction_of_isFunc hfF) hk
      have hsK : s ∈ K₀ := (hK₀.unpair (hfn ▸ hf_mem_K n)).2
      have hmas := (mem_assignments hD).mp (hchain.member hbs).assignment
      have hdsK : dom s ∈ K₀ := dom_mem_model hK₀.toElemModel hsK hmas.2.2.1
      have his : i ∈ dom s := mem_dom.mpr ⟨v, hsv⟩
      exact ⟨(ZFSet.pair_mem_prod.mp (hmas.2.1 hsv)).1, hK₀.countable_sub hdsK hmas.2.2.2 his⟩
    · rintro ⟨hiD, hiK⟩
      obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain heI.1 hiK)
      obtain ⟨b, s, heq, his⟩ := ((hfStep (zfNat n) (zfNat_mem_omega n)).2.2
        (hf_mem_K n) i hiK hn).1 hiD
      obtain ⟨v, hv⟩ := mem_dom.mp his
      have hsub : s ⊆ t := fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨s, mem_ran.mpr
        ⟨b, mem_ran.mpr ⟨zfNat (n + 1),
        heq ▸ pair_apply_mem_of_isFunc hfF (zfNat_mem_omega (n + 1))⟩⟩,
        hz⟩
      exact ⟨v, hsub hv⟩
  have hgen : IsNGenericIn M (prep hD true) K₀ a := by
    refine ⟨hma.family, fun E hEK _ hED ↦ ?_⟩
    let E' := ZFSet.sep (fun p ↦ ∃ b ∈ E, ∃ s, p = ZFSet.pair b s) (distinguished hD).P
    have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∃ b ∈ ρ 1, ∃ v ∈ ρ 0, ∃ s ∈ v, ρ 0 = ZFSet.pair b s := by pure_delta0
    have hE'K : E' ∈ K₀ := hK₀.sep hD0 [E] (by simp [hEK]) hMK fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨b, hb, _, _, s, _, he⟩ ↦ ⟨b, hb, s, he⟩,
        fun ⟨b, hb, s, he⟩ ↦ ⟨b, hb, {b, s}, he ▸ ZFSet.mem_pair.mpr (.inr rfl),
          s, ZFSet.mem_pair.mpr (.inr rfl), he⟩⟩
    have hE'D : (distinguished hD).IsDense E' := fun p hp ↦ by
      obtain ⟨b, s, rfl, hmb⟩ := marked_cases hp
      have hins : (prep hD true).Le (insert s b) b := hmb.insert
      obtain ⟨b', hb'E, hb'b⟩ := hED (insert s b) hins.mem_left
      have hsb' : s ∈ b' := (prep_le.mp hb'b).2.2 (ZFSet.mem_insert s b)
      obtain ⟨s', hs', hs's⟩ := exists_marked hb'b.mem_left hmb.assignment fun v hv ↦
        (mem_prep.mp hb'b.mem_left).2.2.2 s hsb' v hv
      exact ⟨ZFSet.pair b' s', ZFSet.mem_sep.mpr ⟨mem_marked.mpr hs', b', hb'E, s', rfl⟩,
        (marked_le hs' hmb).mpr ⟨(prep_le.mp (hb'b.trans hins)).2.2, hs's⟩⟩
    obtain ⟨p, hpE', hpK, hpL⟩ := hmeet_D E' hE'K hE'D
    obtain ⟨_, b, hbE, s, rfl⟩ := ZFSet.mem_sep.mp hpE'
    have hba : (prep hD true).Le a b := (prodPoset_le_iff.mp (distinguished_le.mp hpL).2.2).1
    exact fun r hra ↦ ⟨b, ZFSet.mem_inter.mpr ⟨hbE, (hK₀.unpair hpK).1⟩,
      r, hra.mem_left, (prep hD true).le_refl r hra.mem_left, hra.trans hba⟩
  have hle_a₀ : (prep hD true).Le a a₀ :=
    (prodPoset_le_iff.mp (distinguished_le.mp
      (hle_C (hf0 ▸ mem_ran.mpr ⟨zfNat 0,
      pair_apply_mem_of_isFunc hfF (zfNat_mem_omega 0)⟩))).2.2).1
  exact ⟨a, t, hma, ZFSet.mem_insert t aInf, hle_a₀, hdom_t, hgen, hmeet_D⟩

end TopologyByExample.Forcing.GuidedIter
