/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelExt

/-!
# Reading Case 2 conditions into Cantor codes inside `N₀`

Constructs `exists_cone_cond_code_in_N0`: for any `m : ℕ` and any condition
`p = (a_p, u_p) ∈ (S'.iters m).poset.P ∩ N`, builds a Cantor code `C_p ∈ N₀`
(where `N₀ := genericSubmodel (S.iters 0).poset N G₀`) of arity `l + m` such
that:
1. `C_p ⊆ codeBase (zfNat (l + m))`,
2. `∃ A_p ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (l + m)) C_p A_p`,
3. `A_p ∩ tuples W₀ c.X (zfNat (l + m)) ∈ N₀`, and
4. for every full `(S.iters m).poset`-generic `G₁` projecting to `G₀`, every
   transitive `W' ⊇ W₁`, and every `z ∈ tuples W' c.X (zfNat l)`:
   `evalCodeOn W' (l + m) C_p (concatTuple l m z (val (roFilter G₁) (iterZName S m)))`
   holds iff `p_base ∈ G₁ ∧ z ∈ val (normFilter G₁) τ_p`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Nice antichain names in `M` -/

/-- Support `{ w ∈ P.P | ∃ u ∈ U, (check P.one u, w) ∈ σ }` of a nice `P`-name. -/
def niceSupport (P_one U σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ u ∈ U, ZFSet.pair (check P_one u) w ∈ σ) (ran σ)

/-- Every fiber of a nice `P`-name `σ ⊆ dom (check P.one U) × P.P` is an antichain. -/
def HasAntichainFibers {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (U σ : ZFSet.{u}) : Prop :=
  ∀ u ∈ U, ∀ w₁ ∈ P.P, ∀ w₂ ∈ P.P,
    ZFSet.pair (check P.one u) w₁ ∈ σ →
    ZFSet.pair (check P.one u) w₂ ∈ σ →
    w₁ ≠ w₂ → ¬ P.Compat w₁ w₂

/-- A nice `P`-name with antichain fibers over a countable base `U` over a ccc poset `P`
has countable support `ran σ` in `M`. -/
theorem isCountableIn_ran_of_antichainFibers {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : ForcingPoset M} (hccc : HasCCC M P) {U σ : ZFSet.{u}}
    (hUm : U ∈ M) (hUc : IsCountableIn M U) (hσm : σ ∈ M)
    (hσ_sub : σ ⊆ ZFSet.prod (dom (check P.one U)) P.P)
    (haf : HasAntichainFibers P U σ) :
    IsCountableIn M (ran σ) := by
  let fib : ZFSet.{u} → ZFSet.{u} := fun u ↦
    ZFSet.sep (fun w ↦ ZFSet.pair (check P.one u) w ∈ σ) P.P
  let F := ZFSet.sep (fun A ↦ ∃ u ∈ U, A = fib u) (powersetIn M P.P)
  have hfib_m : ∀ u ∈ U, fib u ∈ M := fun u _ ↦
    sep_mem_of_definable (by
      have _ := hσm; have _ : check P.one u ∈ M := by
        exact check_mem P.one_mem (TransitiveModel.trans hUm (by assumption))
      zfdef) P.P_mem
  have hFm : F ∈ M := by
    have _ := hUm; have _ := P.P_mem; have _ := hσm
    have hck := definable2_check (M := M) P.one_mem
    have hd : Definable1 M fun A ↦ ∃ u ∈ U, ∃ cu ∈ M, cu = check P.one u ∧
        (∀ w ∈ A, w ∈ P.P) ∧ ∀ w ∈ P.P, w ∈ A ↔ ZFSet.pair cu w ∈ σ := by zfdef [hck]
    exact sep_mem_of_definable (hd.of_iff fun A hA ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦ by
        have hcuM := check_mem P.one_mem (TransitiveModel.trans hUm hu)
        constructor
        · rintro ⟨_, _, rfl, hsub, hi⟩
          exact ZFSet.ext fun w ↦ ⟨fun hw ↦ ZFSet.mem_sep.mpr ⟨hsub w hw, (hi w (hsub w hw)).mp hw⟩,
            fun hw ↦ (hi w (ZFSet.mem_sep.mp hw).1).mpr (ZFSet.mem_sep.mp hw).2⟩
        · intro he
          exact ⟨_, hcuM, rfl, fun w hw ↦ (ZFSet.mem_sep.mp (he ▸ hw)).1,
            fun w hw ↦ by rw [he, ZFSet.mem_sep]; exact and_iff_right hw⟩) (powersetIn_mem P.P_mem)
  have hFc : IsCountableIn M F := by
    obtain ⟨f, hfm, hff, hfi⟩ := hUc
    let g := ZFSet.pairSep (fun A n ↦ ∃ u ∈ U, A = fib u ∧ ZFSet.pair u n ∈ f) F ZFSet.omega.{u}
    have hgm : g ∈ M := by
      have _ := hUm; have _ := hfm; have _ := P.P_mem; have _ := hσm
      have hck := definable2_check (M := M) P.one_mem
      have hd : Definable2 M fun A n ↦ ∃ u ∈ U, ∃ cu ∈ M, cu = check P.one u ∧
          (∀ w ∈ A, w ∈ P.P) ∧ (∀ w ∈ P.P, w ∈ A ↔ ZFSet.pair cu w ∈ σ) ∧
          ZFSet.pair u n ∈ f := by zfdef [hck]
      exact pairSep_mem (hd.of_iff fun A n ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ by
          have hcuM := check_mem P.one_mem (TransitiveModel.trans hUm hu)
          constructor
          · rintro ⟨_, _, rfl, hsub, hi, hf⟩
            exact ⟨ZFSet.ext fun w ↦
              ⟨fun hw ↦ ZFSet.mem_sep.mpr ⟨hsub w hw, (hi w (hsub w hw)).mp hw⟩,
               fun hw ↦ (hi w (ZFSet.mem_sep.mp hw).1).mpr (ZFSet.mem_sep.mp hw).2⟩, hf⟩
          · rintro ⟨he, hf⟩
            exact ⟨_, hcuM, rfl, fun w hw ↦ (ZFSet.mem_sep.mp (he ▸ hw)).1,
              fun w hw ↦ by rw [he, ZFSet.mem_sep]; exact and_iff_right hw, hf⟩) hFm omega_mem
    let g' := ZFSet.sep (fun p ↦ ∃ A ∈ F, ∃ n ∈ ZFSet.omega.{u}, p = ZFSet.pair A n ∧
      ZFSet.pair A n ∈ g ∧ ∀ m ∈ n, ZFSet.pair A m ∉ g) (ZFSet.prod F ZFSet.omega.{u})
    have hg'm : g' ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hFm omega_mem)
    refine ⟨g', hg'm, ⟨ZFSet.sep_subset, fun A hA ↦ ?_⟩, fun A₁ _ A₂ _ n hnw h1 h2 ↦ ?_⟩
    · obtain ⟨_, u, hu, rfl⟩ := ZFSet.mem_sep.mp hA
      obtain ⟨n₀, hn₀⟩ := mem_dom.mp ((dom_eq_of_isFunc hff).symm ▸ hu)
      have hn₀w := (ZFSet.pair_mem_prod.mp (hff.1 hn₀)).2
      obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hn₀w
      have hexk : ∃ k : ℕ, ZFSet.pair (fib u) (zfNat k) ∈ g :=
        ⟨k₀, Filling.pair_mem_pairSep.mpr ⟨hA, hn₀w, u, hu, rfl, hn₀⟩⟩
      classical
      let km := Nat.find hexk
      have hkm : ZFSet.pair (fib u) (zfNat km) ∈ g := Nat.find_spec hexk
      have hmin : ∀ m ∈ zfNat km, ZFSet.pair (fib u) m ∉ g := fun m hm hg ↦ by
        obtain ⟨j, rfl⟩ := index_cases hm
        exact Nat.find_min hexk j.isLt hg
      refine ⟨zfNat km, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, zfNat_mem_omega km⟩,
        fib u, hA, zfNat km, zfNat_mem_omega km, rfl, hkm, hmin⟩, fun m hm ↦ ?_⟩
      obtain ⟨_, A', _, n', hn'w, he, hmg, hmless⟩ := ZFSet.mem_sep.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn'w
      rcases lt_trichotomy j km with h | h | h
      · exact (hmin (zfNat j) (zfNat_mem_iff.mpr h) hmg).elim
      · exact congrArg zfNat h
      · exact (hmless (zfNat km) (zfNat_mem_iff.mpr h) hkm).elim
    · obtain ⟨_, _, _, _, _, he1, hg1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, he2, hg2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      obtain ⟨u₁, hu₁, rfl, hf₁⟩ := (Filling.pair_mem_pairSep.mp hg1).2.2
      obtain ⟨u₂, hu₂, rfl, hf₂⟩ := (Filling.pair_mem_pairSep.mp hg2).2.2
      rw [hfi u₁ hu₁ u₂ hu₂ _ hnw hf₁ hf₂]
  have hmem_c : ∀ A ∈ F, IsCountableIn M A := fun A hA ↦ by
    obtain ⟨_, u, hu, rfl⟩ := ZFSet.mem_sep.mp hA
    exact hccc (fib u) (hfib_m u hu) ⟨ZFSet.sep_subset, fun w₁ hw₁ w₂ hw₂ hne ↦
      haf u hu w₁ (ZFSet.mem_sep.mp hw₁).1 w₂ (ZFSet.mem_sep.mp hw₂).1
        (ZFSet.mem_sep.mp hw₁).2 (ZFSet.mem_sep.mp hw₂).2 hne⟩
  have hsub : ran σ ⊆ ZFSet.sUnion F := fun w hw ↦ by
    obtain ⟨c', hc'⟩ := mem_ran.mp hw
    obtain ⟨hd, hwP⟩ := ZFSet.pair_mem_prod.mp (hσ_sub hc')
    obtain ⟨_, hx⟩ := mem_dom.mp hd
    obtain ⟨u, hu, he⟩ := mem_check.mp hx
    have hce : c' = check P.one u := (ZFSet.pair_inj.mp he).1
    rw [hce] at hc'
    exact ZFSet.mem_sUnion.mpr ⟨fib u, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn P.P_mem).mpr ⟨hfib_m u hu, ZFSet.sep_subset⟩, u, hu, rfl⟩,
      ZFSet.mem_sep.mpr ⟨hwP, hc'⟩⟩
  exact isCountableIn_of_subset (ran_mem hσm) (sUnion_mem hFm) hsub
    (isCountableIn_sUnion_of_isCountableIn hFm hFc hmem_c)

/-- Injectivity of canonical check names with respect to a fixed condition `o`. -/
private theorem check_inj_n0 {o x y : ZFSet.{u}} (h : check o x = check o y) : x = y := by
  induction hx : x.rank using WellFoundedLT.induction generalizing x y with
  | ind _ ih =>
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · have hmem : ZFSet.pair (check o z) o ∈ check o y := h ▸ mem_check.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, he⟩ := mem_check.mp hmem
      exact (ih z.rank (hx ▸ ZFSet.rank_lt_of_mem hz) (ZFSet.pair_inj.mp he).1 rfl).symm ▸ hw
    · have hmem : ZFSet.pair (check o z) o ∈ check o x := h.symm ▸ mem_check.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, he⟩ := mem_check.mp hmem
      have heq := (ih w.rank (hx ▸ ZFSet.rank_lt_of_mem hw) (ZFSet.pair_inj.mp he).1.symm rfl).symm
      exact heq ▸ hw

/-- Every `P`-name `τ` for a subset of `U ∈ M` is equivalent in every `P`-generic
extension to a nice `P`-name `σ ⊆ dom (check P.one U) × P.P` with antichain fibers. -/
theorem exists_nice_antichain_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {U τ : ZFSet.{u}} (hUm : U ∈ M.carrier) (hτm : τ ∈ M.carrier)
    (hτis : IsName P.P τ)
    (hτ_sub : ∀ G, ∀ _hG : IsGeneric P G, val G τ ⊆ U) :
    ∃ σ ∈ M.carrier,
      σ ⊆ ZFSet.prod (dom (check P.one U)) P.P ∧
      IsName P.P σ ∧
      HasAntichainFibers P U σ ∧
      ∀ G, ∀ _hG : IsGeneric P G, val G σ = val G τ := by
  let S : ZFSet.{u} → ZFSet.{u} := fun u ↦
    ZFSet.sep (fun p ↦ ForcesMem P p (check P.one u) τ) P.P
  have hS_m : ∀ u ∈ U, S u ∈ M.carrier := fun u hu ↦ by
    have _ := P.P_mem; have _ := hτm
    have _ : check P.one u ∈ M.carrier := check_mem P.one_mem (TransitiveModel.trans hUm hu)
    have hf := definable3_forcesMem P
    exact sep_mem_of_definable (by zfdef [hf]) P.P_mem
  have hdef_sel : Definable2 M.carrier fun u A ↦
      A ∈ antichainsIn M.carrier P ∧ A ⊆ S u ∧ ∀ p ∈ S u, ∃ q ∈ A, P.Compat p q := by
    have _ := P.P_mem; have _ := P.le_mem; have _ := hτm
    have hfm := definable3_forcesMem P
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hle := CapturePatterns.le_def P
    have hcp : Definable2 M.carrier P.Compat := by unfold ForcingPoset.Compat; zfdef [hle]
    have hd : Definable2 M.carrier fun u A ↦
        (∀ w ∈ A, w ∈ P.P) ∧
        (∀ w₁ ∈ A, ∀ w₂ ∈ A, w₁ ≠ w₂ → ¬ P.Compat w₁ w₂) ∧
        ∃ cu ∈ M.carrier, cu = check P.one u ∧
        (∀ w ∈ A, ForcesMem P w cu τ) ∧
        ∀ p ∈ P.P, ForcesMem P p cu τ → ∃ q ∈ A, P.Compat p q := by zfdef [hfm, hck, hcp]
    exact hd.of_iff fun ρ hρ ↦ by
      have hcuM := check_mem P.one_mem (hρ 0)
      constructor
      · rintro ⟨hsub, hanti, _, _, hcue, hfor, hmax⟩
        subst hcue
        exact ⟨(mem_antichainsIn P).mpr ⟨hρ 1, hsub, hanti⟩,
          fun w hw ↦ ZFSet.mem_sep.mpr ⟨hsub w hw, hfor w hw⟩,
          fun p hp ↦ hmax p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
      · rintro ⟨ha, hsub, hmax⟩
        obtain ⟨_, hsubP, hanti⟩ := (mem_antichainsIn P).mp ha
        exact ⟨hsubP, hanti, _, hcuM, rfl, fun w hw ↦ (ZFSet.mem_sep.mp (hsub hw)).2,
          fun p hp hf ↦ hmax p (ZFSet.mem_sep.mpr ⟨hp, hf⟩)⟩
  obtain ⟨F, hFm, hFf, hFspec⟩ := exists_selector_of_definable hUm (powersetIn_mem P.P_mem)
    hdef_sel fun u hu ↦ by
      obtain ⟨A, hA, hAs, hAm⟩ := exists_max_antichain_in_subset P (hS_m u hu) ZFSet.sep_subset
      exact ⟨A, (mem_powersetIn P.P_mem).mpr
        ⟨((mem_antichainsIn P).mp hA).1, ((mem_antichainsIn P).mp hA).2.1⟩, hA, hAs, hAm⟩
  let pool := ZFSet.prod (dom (check P.one U)) P.P
  let σ := ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ w ∈ apply F u, z = ZFSet.pair (check P.one u) w) pool
  have hσm : σ ∈ M.carrier := by
    have _ := hUm; have _ := P.P_mem; have _ := hFm
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hd : Definable1 M.carrier fun z ↦ ∃ u ∈ U, ∃ A ∈ M.carrier, ZFSet.pair u A ∈ F ∧
        ∃ w ∈ A, ∃ cu ∈ M.carrier, cu = check P.one u ∧ z = ZFSet.pair cu w := by
      zfdef [hck]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦ by
        have hAm : apply F u ∈ M.carrier := apply_mem hFm (TransitiveModel.trans hUm hu)
        have hcuM : check P.one u ∈ M.carrier :=
          check_mem P.one_mem (TransitiveModel.trans hUm hu)
        have hpa := pair_apply_mem (isFunction_of_isFunc hFf)
          ((dom_eq_of_isFunc hFf).symm ▸ hu)
        constructor
        · rintro ⟨_, _, hp, w, hw, _, _, rfl, he⟩
          have := apply_eq_of_mem (isFunction_of_isFunc hFf) hp
          exact ⟨w, this ▸ hw, he⟩
        · rintro ⟨w, hw, he⟩
          exact ⟨apply F u, hAm, hpa, w, hw, _, hcuM, rfl, he⟩)
      (prod_mem (dom_mem (check_mem P.one_mem hUm)) P.P_mem)
  have hσis : IsName P.P σ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨hzl, u, _, w, _, he⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check P.one u, w, he, (ZFSet.pair_mem_prod.mp (he ▸ hzl)).2,
      isName_check P.one_mem_P u⟩
  have haf : HasAntichainFibers P U σ := fun u hu w₁ _ w₂ _ h1 h2 hne ↦ by
    have hmem : ∀ {w}, ZFSet.pair (check P.one u) w ∈ σ → w ∈ apply F u := fun {w} hw ↦ by
      obtain ⟨_, u', _, w', hw', he⟩ := ZFSet.mem_sep.mp hw
      have hce := (ZFSet.pair_inj.mp he).1
      have hwe := (ZFSet.pair_inj.mp he).2
      have hu'eq : u = u' := check_inj_n0 hce
      subst hu'eq; subst hwe; exact hw'
    exact ((mem_antichainsIn P).mp (hFspec u hu).1).2.2 w₁ (hmem h1) w₂ (hmem h2) hne
  refine ⟨σ, hσm, ZFSet.sep_subset, hσis, haf, fun G hG ↦ ZFSet.ext fun x ↦ ?_⟩
  constructor
  · intro hx
    obtain ⟨c', w, hcw, hwG, rfl⟩ := Forcing.mem_val.mp hx
    obtain ⟨_, u, hu, w', hw', he⟩ := ZFSet.mem_sep.mp hcw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hfor : ForcesMem P w (check P.one u) τ :=
      (ZFSet.mem_sep.mp ((hFspec u hu).2.1 hw')).2
    exact (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hUm hu))
      hτm (isName_check P.one_mem_P u) hτis).mpr ⟨w, hwG, hfor⟩
  · intro hx
    have hxU : x ∈ U := hτ_sub G hG hx
    have hm : val G (check P.one x) ∈ val G τ := by rwa [val_check hG.one_mem]
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hUm hxU))
      hτm (isName_check P.one_mem_P x) hτis).mp hm
    -- Hit `{ q ∈ P.P | (∃ w ∈ apply F x, P.Le q w) ∨ ¬ P.Compat q p₀ }` in `M`.
    let D := ZFSet.sep (fun q ↦ (∃ w ∈ apply F x, P.Le q w) ∨ ¬ P.Compat q p₀) P.P
    have hDm : D ∈ M.carrier := by
      have _ := P.P_mem; have _ : apply F x ∈ M.carrier :=
        apply_mem hFm (TransitiveModel.trans hUm hxU)
      have _ : p₀ ∈ M.carrier := TransitiveModel.trans P.P_mem (hG.subset hp₀G)
      have hle := CapturePatterns.le_def P
      have hcp : Definable2 M.carrier P.Compat := by unfold ForcingPoset.Compat; zfdef [hle]
      exact sep_mem_of_definable (by zfdef [hle, hcp]) P.P_mem
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDm fun r hr ↦ by
      by_cases hc : P.Compat r p₀
      · obtain ⟨v, hv, hvr, hvp₀⟩ := hc
        have hvS : v ∈ S x := ZFSet.mem_sep.mpr ⟨hv, hp₀F.mono hvp₀⟩
        obtain ⟨w, hwA, q, hqP, hqv, hqw⟩ := (hFspec x hxU).2.2 v hvS
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, .inl ⟨w, hwA, hqw⟩⟩, hqv.trans hvr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    rcases (ZFSet.mem_sep.mp hqD).2 with ⟨w, hwA, hqw⟩ | hnc
    · have hwG := hG.upward hqG (((mem_antichainsIn P).mp (hFspec x hxU).1).2.1 hwA) hqw
      exact Forcing.mem_val.mpr ⟨check P.one x, w, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨x, hxU, rfl⟩⟩,
          ((mem_antichainsIn P).mp (hFspec x hxU).1).2.1 hwA⟩, x, hxU, w, hwA, rfl⟩,
        hwG, val_check hG.one_mem x⟩
    · exact (hnc (hG.compat hqG hp₀G)).elim

/-! ### 2. `d0f_borelEval`: bounded `D0F` specification of a Borel code tree + eval table -/

/-- `D0F` asserting `pair s (pair k2 (pair i (pair j b))) ∈ C`
(all nested pairs witnessed via bounded quantifiers inside `C` and its elements). -/
private def d0f_leafMem (iC is ik2 ii ij ib : ℕ) : D0F :=
  -- `0 = q ∈ C` (shift +1)
  D0F.bex iC
    -- `0 = u1 ∈ q` (shift +2), `0 = y ∈ u1` (shift +3)
    (D0F.bex 0 (D0F.bex 0
      (D0F.and (D0F.isPair 2 (is + 3) 0)
        -- `0 = u2 ∈ y` (shift +4), `0 = z ∈ u2` (shift +5)
        (D0F.bex 0 (D0F.bex 0
          (D0F.and (D0F.isPair 2 (ik2 + 5) 0)
            -- `0 = u3 ∈ z` (shift +6), `0 = w ∈ u3` (shift +7)
            (D0F.bex 0 (D0F.bex 0
              (D0F.and (D0F.isPair 2 (ii + 7) 0)
                (D0F.isPair 0 (ij + 7) (ib + 7)))))))))))

private theorem eval_d0f_leafMem {iC is ik2 ii ij ib : ℕ} {ρ : ℕ → ZFSet.{u}} :
    (d0f_leafMem iC is ik2 ii ij ib).eval ρ ↔
      ZFSet.pair (ρ is) (ZFSet.pair (ρ ik2) (ZFSet.pair (ρ ii) (ZFSet.pair (ρ ij) (ρ ib)))) ∈
        ρ iC := by
  have hmem_pair : ∀ a b : ZFSet.{u}, ∃ u ∈ ZFSet.pair a b, b ∈ u := fun a b ↦
    ⟨{a, b}, by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩
  simp only [d0f_leafMem, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨q, hq, _, _, y, _, he1, _, _, z, _, he2, _, _, w, _, he3, he4⟩
    rw [he4] at he3; rw [he3] at he2; rw [he2] at he1; exact he1 ▸ hq
  · intro hm
    set w := ZFSet.pair (ρ ij) (ρ ib)
    set z := ZFSet.pair (ρ ii) w
    set y := ZFSet.pair (ρ ik2) z
    set q := ZFSet.pair (ρ is) y
    obtain ⟨u1, hu1, hy⟩ := hmem_pair (ρ is) y
    obtain ⟨u2, hu2, hz⟩ := hmem_pair (ρ ik2) z
    obtain ⟨u3, hu3, hw⟩ := hmem_pair (ρ ii) w
    exact ⟨q, hm, u1, hu1, y, hy, rfl, u2, hu2, z, hz, rfl, u3, hu3, w, hw, rfl, rfl⟩

/-- `D0F` asserting `∃ s' ∈ D, pair (pair s k) s' ∈ snocT ∧ P(s', ρ)`. -/
private def d0f_hasSnoc (iD isnoc is ik : ℕ) (P : D0F) : D0F :=
  -- Inside `bex iD`: `0 = s'`, shifted by `+1`.
  -- Inside `bex (isnoc+1)`: `0 = q = pair (pair s k) s'`, shifted by `+2`.
  -- Inside `bex 0`: `0 = p = pair s k`, shifted by `+3`.
  D0F.bex iD (D0F.and
    (D0F.bex (isnoc + 1) (D0F.bex 0 (D0F.bex 0
      (D0F.and (D0F.isPair 0 (is + 4) (ik + 4))
        (D0F.and (D0F.isPair 2 0 3) (D0F.mem 2 (isnoc + 4)))))))
    P)

private theorem eval_d0f_hasSnoc {iD isnoc is ik : ℕ} {P : D0F} {ρ : ℕ → ZFSet.{u}} :
    (d0f_hasSnoc iD isnoc is ik P).eval ρ ↔
      ∃ s' ∈ ρ iD, ZFSet.pair (ZFSet.pair (ρ is) (ρ ik)) s' ∈ ρ isnoc ∧
        P.eval (envCons s' ρ) := by
  simp only [d0f_hasSnoc, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ]
  refine exists_congr fun s' ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  constructor
  · rintro ⟨q, hq, _, _, p, _, hp1, hp2, _⟩
    rw [hp1] at hp2; exact hp2 ▸ hq
  · intro hm
    refine ⟨ZFSet.pair (ZFSet.pair (ρ is) (ρ ik)) s', hm,
      {ZFSet.pair (ρ is) (ρ ik)},
      by unfold ZFSet.pair; exact ZFSet.mem_insert _ _,
      ZFSet.pair (ρ is) (ρ ik), ZFSet.mem_singleton.mpr rfl, rfl, rfl, hm⟩

/-- `D0F` checking `∀ u ∈ tup, (s, u) ∈ E ↔ ∃ ui, (i, ui) ∈ u ∧ (j, b) ∈ ui`
(env inside node: `0=s, 1=C, 2=D, 3=rk, 4=E, 5=τ, 6=α, 7=l, 8=lbl, 9=cb, 10=fs,
11=ω, 12=k0, 13=k1, 14=k2, 15=snocT, 16=tup`). -/
private def d0f_leafClause : D0F :=
  -- Under `bex 7` (`i`), `bex 12` (`j`), `bex 13` (`b`), shift is `+3`:
  -- `s=3, C=4, E=7, k2=17, tup=19`.
  D0F.bex 7 (D0F.bex 12 (D0F.bex 13
    (D0F.and (d0f_leafMem 4 3 17 2 1 0)
      (D0F.ball 19
        -- Inside `ball 19`: `0=u`, shift `+4`: `s=4, E=8, i=3, j=2, b=1`.
        (D0F.iff (D0F.pairMem 8 4 0)
          -- `∃ p ∈ u, ∃ v ∈ p, ∃ ui ∈ v, p = (i, ui) ∧ (j, b) ∈ ui`
          (D0F.bex 0 (D0F.bex 0 (D0F.bex 0
            (D0F.and (D0F.isPair 2 6 0) (D0F.pairMem 0 5 4))))))))))

/-- `D0F` checking `(C, D, rk, E)` is a deterministic arity-`l` Borel code tree
with ordinal bound `α`, `snoc`-graph `snocT`, evaluation table `E ⊆ D × tup`
matching `B` at root `k0` (env: `0=C, 1=D, 2=rk, 3=E, 4=B, 5=α, 6=l, 7=lbl, 8=cb,
9=fs, 10=ω, 11=k0, 12=k1, 13=k2, 14=snocT, 15=tup`). -/
private def d0f_borelEval : D0F :=
  let hC_sub : D0F := D0F.ball 0 (D0F.mem 0 9)
  let hD_sub : D0F := D0F.ball 1 (D0F.mem 0 10)
  let h0D : D0F := D0F.mem 11 1
  -- Deterministic: ∀ s ∈ finSeqs ω, ∀ a ∈ lbl, (s, a) ∈ C → ∀ b ∈ lbl, (s, b) ∈ C → a = b
  let hdet : D0F := D0F.ball 9 (D0F.ball 8 (D0F.imp (D0F.pairMem 2 1 0)
    (D0F.ball 9 (D0F.imp (D0F.pairMem 3 2 0) (.eq 0 1)))))
  -- `rk : D → α` is a function
  let hrk_sub : D0F := D0F.ball 2 (D0F.bex 2 (D0F.bex 7 (D0F.isPair 2 1 0)))
  let hrk_tot : D0F := D0F.ball 1 (D0F.bex 6 (D0F.and (D0F.pairMem 4 1 0)
    (D0F.ball 7 (D0F.imp (D0F.pairMem 5 2 0) (.eq 0 1)))))
  -- `E ⊆ D × tup`
  let hE_sub : D0F := D0F.ball 3 (D0F.bex 2 (D0F.bex 17 (D0F.isPair 2 1 0)))
  -- Inside `ball 1`: `0 = s`, shift `+1`: `C=1, D=2, rk=3, E=4, B=5, α=6, l=7,
  -- lbl=8, cb=9, fs=10, ω=11, k0=12, k1=13, k2=14, snoc=15, tup=16`.
  let hnode : D0F := D0F.ball 1 (
    let hneg : D0F := D0F.and (D0F.pairMem 1 0 12)
      (d0f_hasSnoc 2 15 0 12
        -- Under `bex D` (`0 = s'`), shift `+1`: `rk=4, α=7, s=1, tup=17, E=5`.
        (D0F.and
          (D0F.bex 7 (D0F.bex 0 (D0F.and (D0F.pairMem 6 3 1) (D0F.pairMem 6 2 0))))
          (D0F.ball 17 (D0F.iff (D0F.pairMem 6 2 0) (D0F.pairMem 6 1 0).not))))
    let hunion : D0F := D0F.and (D0F.pairMem 1 0 13)
      (D0F.and
        -- `∀ k ∈ ω, ∃ s' ∈ D, ((s, k), s') ∈ snoc ∧ ∃ γ ∈ α, ∃ γ' ∈ γ, (s, γ) ∈ rk ∧ (s', γ') ∈ rk`
        (D0F.ball 11 (d0f_hasSnoc 3 16 1 0
          -- Under `ball ω` (`k`) + `bex D` (`s'`), shift `+2`: `rk=5, α=8, s=2`.
          (D0F.bex 8 (D0F.bex 0 (D0F.and (D0F.pairMem 7 4 1) (D0F.pairMem 7 2 0))))))
        -- `∀ u ∈ tup, (s, u) ∈ E ↔ ∃ k ∈ ω, ∃ s' ∈ D, ((s, k), s') ∈ snoc ∧ (s', u) ∈ E`
        (D0F.ball 16 (D0F.iff (D0F.pairMem 5 1 0)
          (D0F.bex 12 (d0f_hasSnoc 4 17 2 0 (D0F.pairMem 7 0 2))))))
    D0F.or d0f_leafClause (D0F.or hneg hunion))
  let hroot : D0F := D0F.ball 15 (D0F.iff (D0F.pairMem 4 12 0) (.mem 0 5))
  hC_sub.and (hD_sub.and (h0D.and (hdet.and (hrk_sub.and (hrk_tot.and
    (hE_sub.and (hnode.and hroot)))))))

/-- Semantic predicate corresponding to `d0f_borelEval`. -/
def IsBorelEvalData {W : Set ZFSet.{u}} [TransitiveModel W]
    (l : ℕ) (X C D rk E B α : ZFSet.{u}) : Prop :=
  C ⊆ codeBase.{u} (zfNat l) ∧
  D ⊆ finSeqs ZFSet.omega.{u} ∧
  (zfNat 0 : ZFSet.{u}) ∈ D ∧
  IsDetCode C ∧
  ZFSet.IsFunc D α rk ∧
  E ⊆ ZFSet.prod D (tuples W X (zfNat l)) ∧
  (∀ s ∈ D,
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      ∀ u ∈ tuples W X (zfNat l), ZFSet.pair s u ∈ E ↔ apply (apply u i) j = b) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ D ∧
      (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ rk ∧ ZFSet.pair (snocSeq s (zfNat 0)) γ' ∈ rk) ∧
      ∀ u ∈ tuples W X (zfNat l), ZFSet.pair s u ∈ E ↔ ZFSet.pair (snocSeq s (zfNat 0)) u ∉ E) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ k ∈ ZFSet.omega.{u}, snocSeq s k ∈ D ∧
        ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ rk ∧ ZFSet.pair (snocSeq s k) γ' ∈ rk) ∧
      ∀ u ∈ tuples W X (zfNat l),
        ZFSet.pair s u ∈ E ↔ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq s k) u ∈ E)) ∧
  (∀ u ∈ tuples W X (zfNat l), ZFSet.pair (zfNat 0) u ∈ E ↔ u ∈ B)

/-- Exact evaluation equivalence between `d0f_borelEval` and `IsBorelEvalData`. -/
private theorem eval_d0f_borelEval {W : Set ZFSet.{u}} [TransitiveModel W]
    {l : ℕ} {X C D rk E B α snocT : ZFSet.{u}}
    (hX : X ∈ W)
    (hsnoc : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ s',
      ZFSet.pair (ZFSet.pair s k) s' ∈ snocT ↔ s' = snocSeq s k)
    (hreal : ∀ u ∈ tuples W X (zfNat l), ∀ i ∈ zfNat l,
      ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (apply u i)) :
    let ρ : ℕ → ZFSet.{u} := fun
      | 0 => C | 1 => D | 2 => rk | 3 => E | 4 => B | 5 => α | 6 => zfNat l
      | 7 => codeLabel (zfNat l) | 8 => codeBase (zfNat l) | 9 => finSeqs ZFSet.omega.{u}
      | 10 => ZFSet.omega.{u} | 11 => zfNat 0 | 12 => zfNat 1 | 13 => zfNat 2
      | 14 => snocT | _ => tuples W X (zfNat l)
    D0F.eval d0f_borelEval ρ ↔ IsBorelEvalData (W := W) l X C D rk E B α := by
  intro ρ
  have hcb_iff : ∀ a b, ZFSet.pair a b ∈ codeBase.{u} (zfNat l) → b ∈ codeLabel (zfNat l) :=
    fun _ _ h ↦ (ZFSet.pair_mem_prod.mp h).2
  have hleaf_iff : ∀ s, D0F.eval d0f_leafClause (envCons s ρ) ↔
      ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
        ∀ u ∈ tuples W X (zfNat l), ZFSet.pair s u ∈ E ↔ apply (apply u i) j = b := fun s ↦ by
    simp only [d0f_leafClause, D0F.eval, D0F.eval_ball, D0F.eval_iff, D0F.eval_pairMem,
      D0F.eval_isPair, eval_d0f_leafMem, envCons_zero, envCons_succ, ρ]
    refine exists_congr fun i ↦ and_congr_right fun hi ↦
      exists_congr fun j ↦ and_congr_right fun hj ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun u hu ↦ iff_congr Iff.rfl ?_
    have huf := (mem_tuples hX (zfNat_mem_omega l)).mp hu
    have hfui := hreal u hu i hi
    have huf_fn : IsFunction u := isFunction_of_isFunc huf
    have hfui_fn : IsFunction (apply u i) := isFunction_of_isFunc hfui
    constructor
    · rintro ⟨p, hp, _, _, ui, _, hpe, hjb⟩
      have he : ui = apply u i := (apply_eq_of_mem huf_fn (hpe ▸ hp)).symm
      exact apply_eq_of_mem hfui_fn (he ▸ hjb)
    · intro happ
      have hp : ZFSet.pair i (apply u i) ∈ u :=
        pair_apply_mem huf_fn (dom_eq_of_isFunc huf ▸ hi)
      have hjb : ZFSet.pair j b ∈ apply u i :=
        happ ▸ pair_apply_mem hfui_fn (dom_eq_of_isFunc hfui ▸ hj)
      exact ⟨ZFSet.pair i (apply u i), hp, {i, apply u i},
        by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        apply u i, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hjb⟩
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  simp only [d0f_borelEval, D0F.eval, D0F.eval_ball, D0F.eval_imp, D0F.eval_or,
    D0F.eval_iff, D0F.eval_pairMem, D0F.eval_isPair, eval_d0f_hasSnoc, hleaf_iff,
    envCons_zero, envCons_succ, ρ, IsBorelEvalData]
  constructor
  · rintro ⟨hCs, hDs, h0D, hdet, hrks, hrkt, hEs, hnode, hroot⟩
    refine ⟨hCs, hDs, h0D, ?_, ⟨?_, ?_⟩, ?_, ?_, ?_⟩
    · intro s a b ha hb
      exact (hdet s (ZFSet.pair_mem_prod.mp (hCs _ ha)).1 a (hcb_iff s a (hCs _ ha)) ha
        b (hcb_iff s b (hCs _ hb)) hb).symm
    · intro z hz
      obtain ⟨s, hs, γ, hγ, he⟩ := hrks z hz
      exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hγ⟩
    · intro s hs
      obtain ⟨γ, hγ, hγm, huniq⟩ := hrkt s hs
      refine ⟨γ, hγm, fun γ' hγ'm ↦ ?_⟩
      obtain ⟨_, _, _, hγ''α, he⟩ := hrks _ hγ'm
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he
      exact huniq γ' hγ''α hγ'm
    · intro z hz
      obtain ⟨s, hs, u, hu, he⟩ := hEs z hz
      exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩
    · intro s hs
      have hsf := hDs _ hs
      rcases hnode s hs with hl | ⟨hc, s', _, hsn, hr, hiff⟩ | ⟨hc, hch, hiff⟩
      · exact .inl hl
      · have hs'e : s' = snocSeq s (zfNat 0) := (hsnoc s hsf (zfNat 0) h0w s').mp hsn
        subst hs'e
        exact .inr (.inl ⟨hc, by assumption, hr, hiff⟩)
      · refine .inr (.inr ⟨hc, fun k hk ↦ ?_, fun u hu ↦ ?_⟩)
        · obtain ⟨s', hs', hsn, hr⟩ := hch k hk
          have hs'e : s' = snocSeq s k := (hsnoc s hsf k hk s').mp hsn
          subst hs'e; exact ⟨hs', hr⟩
        · rw [hiff u hu]
          refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
          constructor
          · rintro ⟨s', _, hsn, hm⟩
            rwa [(hsnoc s hsf k hk s').mp hsn] at hm
          · intro hm
            obtain ⟨s', hs', hsn, _⟩ := hch k hk
            have hs'e : s' = snocSeq s k := (hsnoc s hsf k hk s').mp hsn
            exact ⟨s', hs', hsn, hs'e ▸ hm⟩
    · intro u hu; exact hroot u hu
  · rintro ⟨hCs, hDs, h0D, hdet, hrkf, hEs, hnode, hroot⟩
    refine ⟨hCs, hDs, h0D, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro s _ a _ ha b _ hb; exact (hdet s a b ha hb).symm
    · intro z hz
      obtain ⟨s, hs, γ, hγ, he⟩ := ZFSet.mem_prod.mp (hrkf.1 hz)
      exact ⟨s, hs, γ, hγ, he⟩
    · intro s hs
      obtain ⟨γ, hγ, huniq⟩ := hrkf.2 s hs
      exact ⟨γ, (ZFSet.pair_mem_prod.mp (hrkf.1 hγ)).2, hγ, fun γ' _ hγ' ↦ huniq γ' hγ'⟩
    · intro z hz
      obtain ⟨s, hs, u, hu, he⟩ := ZFSet.mem_prod.mp (hEs hz)
      exact ⟨s, hs, u, hu, he⟩
    · intro s hs
      have hsf := hDs hs
      rcases hnode s hs with hl | ⟨hc, hsn, hr, hiff⟩ | ⟨hc, hch, hiff⟩
      · exact .inl hl
      · exact .inr (.inl ⟨hc, snocSeq s (zfNat 0), hsn,
          (hsnoc s hsf (zfNat 0) h0w _).mpr rfl, hr, hiff⟩)
      · refine .inr (.inr ⟨hc, fun k hk ↦ ?_, fun u hu ↦ ?_⟩)
        · exact ⟨snocSeq s k, (hch k hk).1, (hsnoc s hsf k hk _).mpr rfl, (hch k hk).2⟩
        · rw [hiff u hu]
          refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
          constructor
          · intro hm
            exact ⟨snocSeq s k, (hch k hk).1, (hsnoc s hsf k hk _).mpr rfl, hm⟩
          · rintro ⟨s', _, hsn, hm⟩
            rwa [(hsnoc s hsf k hk s').mp hsn] at hm
    · intro u hu; exact hroot u hu

/-- `IsBorelEvalData` implies `HasEval W X (zfNat l) C B` whenever `α ∈ aleph1In W` is an ordinal
and `B ⊆ tuples W X (zfNat l)`. -/
theorem hasEval_of_isBorelEvalData {W : Set ZFSet.{u}} [TransitiveModel W]
    {l : ℕ} {X C D rk E B α : ZFSet.{u}}
    (hXm : X ∈ W) (_hCm : C ∈ W) (hDm : D ∈ W) (hrkm : rk ∈ W) (hEm : E ∈ W)
    (hαm : α ∈ W) (hαo : α.IsOrdinal) (_hα1 : α ∈ aleph1In W)
    (hBsub : B ⊆ tuples W X (zfNat l))
    (h : IsBorelEvalData (W := W) l X C D rk E B α) :
    HasEval W X (zfNat l) C B := by
  obtain ⟨hCsub, hDsub, h0D, hdet, hrkf, hEsub, hnode, hroot⟩ := h
  have hlm : zfNat.{u} l ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hTm : tuples W X (zfNat l) ∈ W := tuples_mem _ hXm _ hlm
  let ev : ZFSet.{u} → ZFSet.{u} := fun s ↦ ZFSet.sep (fun u ↦ ZFSet.pair s u ∈ E)
    (tuples W X (zfNat l))
  let f := ZFSet.pairSep (fun s A ↦ A = ev s) D (powersetIn W (tuples W X (zfNat l)))
  have hfm : f ∈ W := by
    have _ := hEm; have _ := hTm
    have hd : Definable2 W fun s A ↦ (∀ u ∈ A, u ∈ tuples W X (zfNat l)) ∧
        ∀ u ∈ tuples W X (zfNat l), u ∈ A ↔ ZFSet.pair s u ∈ E := by zfdef
    exact pairSep_mem (hd.of_iff fun s A ↦ ⟨fun ⟨hsub, hi⟩ ↦ ZFSet.ext fun u ↦
        ⟨fun hu ↦ ZFSet.mem_sep.mpr ⟨hsub u hu, (hi u (hsub u hu)).mp hu⟩,
         fun hu ↦ (hi u (ZFSet.mem_sep.mp hu).1).mpr (ZFSet.mem_sep.mp hu).2⟩,
      fun he ↦ ⟨fun u hu ↦ (ZFSet.mem_sep.mp (he ▸ hu)).1,
        fun u hu ↦ by rw [he, ZFSet.mem_sep]; exact and_iff_right hu⟩⟩) hDm (powersetIn_mem hTm)
  have hf_f : ZFSet.IsFunc D (powersetIn W (tuples W X (zfNat l))) f :=
    ⟨Filling.pairSep_subset, fun s hs ↦ by
      have hsm := TransitiveModel.trans hDm hs
      have hevm : ev s ∈ W := sep_mem_of_definable (by zfdef) hTm
      refine ⟨ev s, Filling.pair_mem_pairSep.mpr
        ⟨hs, (mem_powersetIn hTm).mpr ⟨hevm, ZFSet.sep_subset⟩, rfl⟩,
        fun A hA ↦ (Filling.pair_mem_pairSep.mp hA).2.2⟩⟩
  have hf_app : ∀ s ∈ D, apply f s = ev s := fun s hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr
        ⟨hs, (mem_powersetIn hTm).mpr
          ⟨sep_mem_of_definable (by have _ := hEm; have _ := TransitiveModel.trans hDm hs; zfdef)
            hTm, ZFSet.sep_subset⟩, rfl⟩)
  have hf_dom : dom f = D := dom_eq_of_isFunc hf_f
  refine ⟨hCsub, hdet, f, hfm, α, hαm, rk, hrkm,
    ⟨hαo, isFunction_of_isFunc hf_f, isFunction_of_isFunc hrkf,
      (dom_eq_of_isFunc hrkf).trans hf_dom.symm, fun s hs ↦ ?_, fun s hs ↦ ?_⟩,
    hf_dom.symm ▸ h0D, ?_⟩
  · rw [hf_dom] at hs
    exact apply_mem_codomain hrkf hs
  · rw [hf_dom] at hs
    rcases hnode s hs with
      ⟨i, hi, j, hj, b, hb, hc, hiff⟩ | ⟨hc, hsn, ⟨γ, _, γ', hγ', hsγ, hsnγ⟩, hiff⟩ |
      ⟨hc, hch, hiff⟩
    · refine .inl ⟨i, hi, j, hj, b, hb, hc, ?_⟩
      rw [hf_app s hs]
      exact ZFSet.ext fun u ↦ by
        rw [ZFSet.mem_sep, CaptureBorelStep.cylSet, ZFSet.mem_sep]
        exact and_congr_right fun hu ↦ hiff u hu
    · refine .inr (.inl ⟨hc, hf_dom.symm ▸ hsn, ?_, ?_⟩)
      · rw [apply_eq_of_mem (isFunction_of_isFunc hrkf) hsγ,
          apply_eq_of_mem (isFunction_of_isFunc hrkf) hsnγ]
        exact hγ'
      · rw [hf_app s hs, hf_app _ hsn]
        exact ZFSet.ext fun u ↦ by
          rw [ZFSet.mem_sep, CaptureTraces.neg, ZFSet.mem_sep]
          exact and_congr_right fun hu ↦ by
            rw [ZFSet.mem_sep]; exact (hiff u hu).trans (not_congr (and_iff_right hu).symm)
    · refine .inr (.inr ⟨hc, fun k hk ↦ ⟨hf_dom.symm ▸ (hch k hk).1, ?_⟩, ?_⟩)
      · obtain ⟨_, γ, _, γ', hγ', hsγ, hsnγ⟩ := hch k hk
        rw [apply_eq_of_mem (isFunction_of_isFunc hrkf) hsγ,
          apply_eq_of_mem (isFunction_of_isFunc hrkf) hsnγ]
        exact hγ'
      · rw [hf_app s hs]
        exact ZFSet.ext fun u ↦ by
          rw [ZFSet.mem_sep, ZFSet.mem_sep]
          exact and_congr_right fun hu ↦ (hiff u hu).trans
            (exists_congr fun k ↦ and_congr_right fun hk ↦ by
              rw [hf_app _ (hch k hk).1, ZFSet.mem_sep]
              exact (and_iff_right hu).symm)
  · change apply f (zfNat 0) = B
    rw [hf_app _ h0D]
    exact ZFSet.ext fun u ↦ ⟨fun hu ↦ (hroot u (ZFSet.mem_sep.mp hu).1).mp (ZFSet.mem_sep.mp hu).2,
      fun hu ↦ ZFSet.mem_sep.mpr ⟨hBsub hu, (hroot u (hBsub hu)).mpr hu⟩⟩

/-! ### 3. `exists_borel_eval_names_in_N`: countable-support Borel eval names in `N` -/

/-- Convert `HasEval W X (zfNat l) C B` into `IsBorelEvalData` with `D = dom E_fn`. -/
theorem isBorelEvalData_of_hasEval {W : Set ZFSet.{u}} [TransitiveModel W]
    {l : ℕ} {X C B : ZFSet.{u}} (hXm : X ∈ W) (he : HasEval W X (zfNat l) C B) :
    ∃ D ∈ W, ∃ rk ∈ W, ∃ E ∈ W, ∃ α ∈ W,
      α.IsOrdinal ∧ IsBorelEvalData (W := W) l X C D rk E B α := by
  obtain ⟨hCsub, hdet, f, hfm, α, hαm, rk, hrkm, hce, hroot, hval⟩ := he
  have hlm : zfNat.{u} l ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hTm : tuples W X (zfNat l) ∈ W := tuples_mem _ hXm _ hlm
  let D := dom f
  have hDm : D ∈ W := dom_mem hfm
  have hDsub : D ⊆ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
    rcases hce.node s hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1
  have hrkf : ZFSet.IsFunc D α rk :=
    ⟨fun z hz ↦ by
        obtain ⟨s, r, he'⟩ := hce.rFun.1 z hz
        rw [he'] at hz ⊢
        have hs : s ∈ D := by dsimp only [D]; rw [← hce.dom_eq]; exact mem_dom.mpr ⟨r, hz⟩
        have hr : r = apply rk s := (apply_eq_of_mem hce.rFun hz).symm
        exact ZFSet.pair_mem_prod.mpr ⟨hs, hr ▸ hce.rank_mem s hs⟩,
      fun s hs ↦ by
        obtain ⟨r, hr⟩ := mem_dom.mp (by dsimp only [D] at hs; rwa [hce.dom_eq])
        exact ⟨r, hr, fun r' hr' ↦ hce.rFun.2 s r' r hr' hr⟩⟩
  let E := ZFSet.sep (fun z ↦ ∃ s ∈ D, ∃ u ∈ tuples W X (zfNat l),
    z = ZFSet.pair s u ∧ u ∈ apply f s) (ZFSet.prod D (tuples W X (zfNat l)))
  have hEm : E ∈ W := by
    have _ := hfm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem hDm hTm)
  have hE_iff : ∀ s ∈ D, ∀ u ∈ tuples W X (zfNat l),
      ZFSet.pair s u ∈ E ↔ u ∈ apply f s := fun s hs u hu ↦ by
    rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, s', _, u', _, he', hm⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'; exact hm,
      fun hm ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩, s, hs, u, hu, rfl, hm⟩⟩
  refine ⟨D, hDm, rk, hrkm, E, hEm, α, hαm, hce.ord, hCsub, hDsub, hroot, hdet, hrkf,
    ZFSet.sep_subset, fun s hs ↦ ?_, fun u hu ↦ by
      change ZFSet.pair ∅ u ∈ E ↔ u ∈ B; rw [hE_iff _ hroot u hu, hval]⟩
  rcases hce.node s hs with
    ⟨i, hi, j, hj, b, hb, hc, hEq⟩ | ⟨hc, hsn, hrk, hEq⟩ | ⟨hc, hch, hEq⟩
  · refine .inl ⟨i, hi, j, hj, b, hb, hc, fun u hu ↦ ?_⟩
    rw [hE_iff s hs u hu, hEq, CaptureBorelStep.cylSet, ZFSet.mem_sep, and_iff_right hu]
  · refine .inr (.inl ⟨hc, hsn,
      ⟨apply rk s, hce.rank_mem s hs, apply rk (snocSeq s (zfNat 0)), hrk,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩,
      fun u hu ↦ ?_⟩)
    rw [hE_iff s hs u hu, hE_iff _ hsn u hu, hEq, CaptureTraces.neg, ZFSet.mem_sep,
      and_iff_right hu]
  · refine .inr (.inr ⟨hc, fun k hk ↦ ⟨(hch k hk).1,
        apply rk s, hce.rank_mem s hs, apply rk (snocSeq s k), (hch k hk).2,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hch k hk).1)⟩,
      fun u hu ↦ ?_⟩)
    rw [hE_iff s hs u hu, hEq, ZFSet.mem_sep, and_iff_right hu]
    exact exists_congr fun k ↦ and_congr_right fun hk ↦ (hE_iff _ (hch k hk).1 u hu).symm

/-- Ground `snocSeq` graph on `finSeqs ZFSet.omega × ZFSet.omega`. -/
def snocGraph : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    z = ZFSet.pair (ZFSet.pair s k) (snocSeq s k))
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))

/-- Exact membership characterization of `snocGraph`. -/
theorem mem_snocGraph {s k s' : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair (ZFSet.pair s k) s' ∈ snocGraph.{u} ↔ s' = snocSeq s k := by
  rw [snocGraph, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, s₁, _, k₁, _, he⟩
    obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  · rintro rfl
    exact ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩, snocSeq_mem_finSeqs hs hk⟩,
      s, hs, k, hk, rfl⟩

/-- Helper: any countable ordinal in `M` belongs to `aleph1In M`. -/
private theorem mem_aleph1In_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {α : ZFSet.{u}} (hαm : α ∈ M) (hαo : α.IsOrdinal) (hαc : IsCountableIn M α) :
    α ∈ aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hαo (isOrdinal_aleph1In (M := M)) with h | rfl | h
  · exact h
  · exact (not_isCountableIn_aleph1In (M := M) hαc).elim
  · exact (not_isCountableIn_aleph1In (M := M)
      (isCountableIn_of_subset aleph1In_mem hαm (hαo.isTransitive _ h) hαc)).elim

/-- Helper: `tuples M X (zfNat l) ∈ heredCardLtIn M θ` for finite `l` and `X ∈ heredCardLtIn M θ`.
-/
private theorem tuples_mem_H_n0 {M : Set ZFSet.{u}} [TransitiveModel M] {θ X : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hXH : X ∈ heredCardLtIn M θ) (l : ℕ) :
    tuples M X (zfNat l) ∈ heredCardLtIn M θ := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hXm : X ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  induction l with
  | zero =>
    have heq : tuples M X (zfNat 0) = {∅} := ZFSet.ext fun u ↦ by
      rw [mem_tuples hXm (zfNat_mem_omega 0), ZFSet.mem_singleton]
      exact ⟨fun hf ↦ ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
              obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
              exact (ZFSet.notMem_empty a ha).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩,
        fun he ↦ he ▸ ⟨fun _ hz ↦ (ZFSet.notMem_empty _ hz).elim,
          fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩⟩
    rw [heq]
    exact singleton_mem_heredCardLtIn hθM hθReg hωθ (empty_mem_heredCardLtIn hθM hθReg.1 hωθ)
  | succ k ih =>
    have hkm : zfNat.{u} k ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
    have hskm : zfNat.{u} (k + 1) ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega (k + 1))
    have htk_m : tuples M X (zfNat k) ∈ M := tuples_mem _ hXm _ hkm
    have htsk_m : tuples M X (zfNat (k + 1)) ∈ M := tuples_mem _ hXm _ hskm
    have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ ih hXH
    have hpm := prod_mem htk_m hXm
    let f := ZFSet.pairSep (fun p v ↦ ∃ u ∈ tuples M X (zfNat k), ∃ x ∈ X,
      p = ZFSet.pair u x ∧ v = insert (ZFSet.pair (zfNat k) x) u)
      (ZFSet.prod (tuples M X (zfNat k)) X) (tuples M X (zfNat (k + 1)))
    have hfm : f ∈ M := by
      have _ := htk_m; have _ := hXm; have _ := hkm
      have hd : Definable2 M fun p v ↦ ∃ u ∈ tuples M X (zfNat k), ∃ x ∈ X,
          p = ZFSet.pair u x ∧ ∀ z ∈ M, z ∈ v ↔ z = ZFSet.pair (zfNat k) x ∨ z ∈ u := by zfdef
      exact pairSep_mem (hd.of_iff fun ρ hρ ↦ exists_congr fun u ↦ and_congr_right fun hu ↦
        exists_congr fun x ↦ and_congr_right fun hx ↦ and_congr_right fun _ ↦
        ⟨fun h ↦ ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ M
            · exact (h z hz).trans ZFSet.mem_insert_iff.symm
            · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 1) h')).elim,
                fun h' ↦ (hz (TransitiveModel.trans (insert_mem
                  (pair_mem hkm (TransitiveModel.trans hXm hx))
                  (TransitiveModel.trans htk_m hu)) h')).elim⟩,
          fun he z _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩) hpm htsk_m
    have hsurj : ∀ v ∈ tuples M X (zfNat (k + 1)),
        ∃ p ∈ ZFSet.prod (tuples M X (zfNat k)) X, ZFSet.pair p v ∈ f := fun v hv ↦ by
      have hvf := (mem_tuples hXm (zfNat_mem_omega (k + 1))).mp hv
      have hk_in : zfNat.{u} k ∈ zfNat (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
      let x := apply v (zfNat k)
      have hxX : x ∈ X := apply_mem_codomain hvf hk_in
      let u := ZFSet.sep (fun z ↦ ∃ i ∈ zfNat k, ∃ y ∈ X, z = ZFSet.pair i y) v
      have hum : u ∈ M := sep_mem_of_definable (by zfdef) (TransitiveModel.trans htsk_m hv)
      have huT : u ∈ tuples M X (zfNat k) := (mem_tuples hXm (zfNat_mem_omega k)).mpr
        ⟨fun z hz ↦ by
            obtain ⟨_, i, hi, y, hy, he⟩ := ZFSet.mem_sep.mp hz
            exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
         fun i hi ↦ by
            obtain ⟨j, rfl⟩ := index_cases hi
            have hiu : zfNat j.val ∈ zfNat (k + 1) := zfNat_mem_iff.mpr (by omega)
            obtain ⟨y, hy, huniq⟩ := hvf.2 (zfNat j.val) hiu
            have hyX := (ZFSet.pair_mem_prod.mp (hvf.1 hy)).2
            exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, zfNat j.val, hi, y, hyX, rfl⟩,
              fun y' hy' ↦ huniq y' (ZFSet.mem_sep.mp hy').1⟩⟩
      have hveq : v = insert (ZFSet.pair (zfNat k) x) u := ZFSet.ext fun z ↦ by
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
        constructor
        · intro hz
          obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hvf.1 hz)
          obtain ⟨j, rfl⟩ := index_cases hi
          by_cases hjk : j.val = k
          · left; rw [hjk]
            exact congrArg (ZFSet.pair (zfNat k)) (apply_eq_of_mem (isFunction_of_isFunc hvf)
              (hjk ▸ hz)).symm
          · right; exact ⟨hz, zfNat j.val, zfNat_mem_iff.mpr (by omega), y, hy, rfl⟩
        · rintro (rfl | ⟨hz, _⟩)
          · exact pair_apply_mem (isFunction_of_isFunc hvf) (dom_eq_of_isFunc hvf ▸ hk_in)
          · exact hz
      exact ⟨ZFSet.pair u x, ZFSet.pair_mem_prod.mpr ⟨huT, hxX⟩,
        Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huT, hxX⟩, hv, u, huT, x, hxX,
          rfl, hveq⟩⟩
    have hff : ZFSet.IsFunc (ZFSet.prod (tuples M X (zfNat k)) X) (tuples M X (zfNat (k + 1))) f :=
      ⟨Filling.pairSep_subset, fun p hp ↦ by
        obtain ⟨u, hu, x, hx, rfl⟩ := ZFSet.mem_prod.mp hp
        have huf := (mem_tuples hXm (zfNat_mem_omega k)).mp hu
        let v := insert (ZFSet.pair (zfNat k) x) u
        have hvt : v ∈ tuples M X (zfNat (k + 1)) := (mem_tuples hXm (zfNat_mem_omega (k + 1))).mpr
          ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
              (fun he ↦ he ▸ ZFSet.pair_mem_prod.mpr
                ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self k), hx⟩)
              (fun hzu ↦ by
                obtain ⟨i, hi, y, hy, he⟩ := ZFSet.mem_prod.mp (huf.1 hzu)
                obtain ⟨j, rfl⟩ := index_cases hi
                exact he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega), hy⟩),
           fun i hi ↦ by
              obtain ⟨j, rfl⟩ := index_cases hi
              by_cases hjk : j.val = k
              · rw [hjk]; refine ⟨x, ZFSet.mem_insert_iff.mpr (.inl rfl), fun y hy ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy with he | hzu
                · exact (ZFSet.pair_inj.mp he).2
                · obtain ⟨i', hi', _, _, he⟩ := ZFSet.mem_prod.mp (huf.1 hzu)
                  have heq := (ZFSet.pair_inj.mp he).1
                  exact (ZFSet.mem_irrefl _ (heq ▸ hi')).elim
              · obtain ⟨y, hy, huniq⟩ := huf.2 (zfNat j.val) (zfNat_mem_iff.mpr (by omega))
                refine ⟨y, ZFSet.mem_insert_iff.mpr (.inr hy), fun y' hy' ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy' with he | hzu
                · exact (hjk (zfNat_injective (ZFSet.pair_inj.mp he).1)).elim
                · exact huniq y' hzu⟩
        exact ⟨v, Filling.pair_mem_pairSep.mpr ⟨hp, hvt, u, hu, x, hx, rfl, rfl⟩,
          fun v' hv' ↦ by
            obtain ⟨_, _, u', _, x', _, he, hve⟩ := Filling.pair_mem_pairSep.mp hv'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact hve⟩⟩
    obtain ⟨_, κ, hκθ, hinj_tc⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hprodH
    have hinj_p : HasInjectionIn M (ZFSet.prod (tuples M X (zfNat k)) X) κ :=
      hasInjectionIn_trans hpm (tc_mem hpm) (TransitiveModel.trans hθM hκθ)
        (hasInjectionIn_of_subset hpm (subset_tc _)) hinj_tc
    have hinj_v : HasInjectionIn M (tuples M X (zfNat (k + 1))) κ :=
      hasInjectionIn_trans htsk_m hpm (TransitiveModel.trans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn htsk_m hpm ⟨f, hfm, hff, hsurj⟩) hinj_p
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ htsk_m
      (fun v hv ↦ by
        obtain ⟨p, _, hpf⟩ := hsurj v hv
        obtain ⟨_, _, u, hu, x, hx, _, hve⟩ := Filling.pair_mem_pairSep.mp hpf
        rw [hve]
        exact insert_mem_heredCardLtIn hθM hθReg hωθ
          (pair_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega k)) (hH _ hXH hx))
          (hH _ ih hu))
      ⟨κ, hκθ, hinj_v⟩

/-- `snocGraph ∈ heredCardLtIn M θ` whenever `omega ∈ θ` and `θ` is regular. -/
theorem snocGraph_mem_H {M : Set ZFSet.{u}} [TransitiveModel M] {θ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ) :
    snocGraph.{u} ∈ heredCardLtIn M θ := by
  have hωH : ZFSet.omega.{u} ∈ heredCardLtIn M θ :=
    omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hfsH : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M θ :=
    finSeqs_mem_heredCardLtIn hθM hθReg hωθ hωH
  have hpoolH := prod_mem_heredCardLtIn hθM hθReg hωθ
    (prod_mem_heredCardLtIn hθM hθReg hωθ hfsH hωH) hfsH
  have hgm : snocGraph.{u} ∈ M := by
    have _ : finSeqs ZFSet.omega.{u} ∈ M := hfs_m
    have _ : ZFSet.omega.{u} ∈ M := omega_mem
    have hsn := CaptureBorelStep.def_snocSeq (V := M)
    have hd : Definable1 M fun z ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ∃ s' ∈ finSeqs ZFSet.omega.{u}, s' = snocSeq s k ∧
        z = ZFSet.pair (ZFSet.pair s k) s' := by zfdef [hsn]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦
        ⟨fun ⟨_, _, he, hz⟩ ↦ he ▸ hz,
         fun hz ↦ ⟨snocSeq s k, snocSeq_mem_finSeqs hs hk, rfl, hz⟩⟩)
      (prod_mem (prod_mem hfs_m omega_mem) hfs_m)
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hgm hpoolH ZFSet.sep_subset

set_option linter.longDeclaration false in
/-- Order-preserving Mostowski collapse of a subset `S ⊆ α` of an ordinal `α` inside `W`:
produces an ordinal `α' ∈ W` and a bijection `π : S → α'` in `W` preserving `∈`. -/
theorem collapse_ordinal_subset {W : Set ZFSet.{u}} [TransitiveModel W]
    {α S : ZFSet.{u}} (hαm : α ∈ W) (hαo : α.IsOrdinal) (hSm : S ∈ W) (hSsub : S ⊆ α) :
    ∃ α' ∈ W, α'.IsOrdinal ∧ ∃ π ∈ W, ZFSet.IsFunc S α' π ∧
      (∀ x ∈ S, ∀ y ∈ S, x ∈ y ↔ apply π x ∈ apply π y) ∧
      (∀ γ ∈ α', ∃ x ∈ S, apply π x = γ) := by
  let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun T f ↦
    IsFunction f ∧ dom f = T ∧
    (∀ x ∈ T, ∀ y ∈ T, y ∈ x → apply f y ∈ apply f x) ∧
    (∀ x ∈ T, ∀ z ∈ apply f x, ∃ y ∈ T, y ∈ x ∧ apply f y = z)
  have hG_uniq : ∀ {T f g : ZFSet.{u}}, T ⊆ α → Good T f → Good T g → f = g := by
    intro T f g hT hf hg
    have hpt : ∀ x, x ∈ T → apply f x = apply g x := by
      intro x
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxT
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨y, hyT, hyx, hfy⟩ := hf.2.2.2 x hxT z hz
          rw [← hfy, ih y hyx hyT]; exact hg.2.2.1 x hxT y hyT hyx
        · obtain ⟨y, hyT, hyx, hgy⟩ := hg.2.2.2 x hxT z hz
          rw [← hgy, ← ih y hyx hyT]; exact hf.2.2.1 x hxT y hyT hyx
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨x, y, rfl⟩ := hf.1.1 p hp
      have hxT : x ∈ T := hf.2.1 ▸ mem_dom.mpr ⟨y, hp⟩
      have he : y = apply f x := (apply_eq_of_mem hf.1 hp).symm
      rw [he, hpt x hxT]
      exact pair_apply_mem hg.1 (hg.2.1.symm ▸ hxT)
    · obtain ⟨x, y, rfl⟩ := hg.1.1 p hp
      have hxT : x ∈ T := hg.2.1 ▸ mem_dom.mpr ⟨y, hp⟩
      have he : y = apply g x := (apply_eq_of_mem hg.1 hp).symm
      rw [he, ← hpt x hxT]
      exact pair_apply_mem hf.1 (hf.2.1.symm ▸ hxT)
  have hG_compat : ∀ {T₁ T₂ f₁ f₂ : ZFSet.{u}},
      T₁ ⊆ T₂ → T₂ ⊆ α →
      (∀ x ∈ T₁, ∀ y ∈ T₂, y ∈ x → y ∈ T₁) →
      Good T₁ f₁ → Good T₂ f₂ → f₁ ⊆ f₂ := by
    intro T₁ T₂ f₁ f₂ hsub hT₂ hdown h1 h2
    have hpt : ∀ x, x ∈ T₁ → apply f₁ x = apply f₂ x := by
      intro x
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hx₁
        have hx₂ := hsub hx₁
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨y, hy₁, hyx, hfy⟩ := h1.2.2.2 x hx₁ z hz
          rw [← hfy, ih y hyx hy₁]; exact h2.2.2.1 x hx₂ y (hsub hy₁) hyx
        · obtain ⟨y, hy₂, hyx, hgy⟩ := h2.2.2.2 x hx₂ z hz
          have hy₁ := hdown x hx₁ y hy₂ hyx
          rw [← hgy, ← ih y hyx hy₁]; exact h1.2.2.1 x hx₁ y hy₁ hyx
    intro p hp
    obtain ⟨x, y, rfl⟩ := h1.1.1 p hp
    have hx₁ : x ∈ T₁ := h1.2.1 ▸ mem_dom.mpr ⟨y, hp⟩
    rw [show y = apply f₁ x from (apply_eq_of_mem h1.1 hp).symm, hpt x hx₁]
    exact pair_apply_mem h2.1 (h2.2.1.symm ▸ hsub hx₁)
  have hG_ord : ∀ {T f : ZFSet.{u}}, T ⊆ α → Good T f →
      (∀ x ∈ T, (apply f x).IsOrdinal) ∧ (ran f).IsOrdinal := by
    intro T f hT hf
    have hfx : ∀ x, x ∈ T → (apply f x).IsOrdinal := by
      intro x
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxT
        have hmem_o : ∀ z ∈ apply f x, z.IsOrdinal := fun z hz ↦ by
          obtain ⟨y, hyT, hyx, rfl⟩ := hf.2.2.2 x hxT z hz
          exact ih y hyx hyT
        refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨?_, hmem_o⟩
        intro z hz w hw
        obtain ⟨y, hyT, hyx, rfl⟩ := hf.2.2.2 x hxT z hz
        obtain ⟨v, hvT, hvy, rfl⟩ := hf.2.2.2 y hyT w hw
        exact hf.2.2.1 x hxT v hvT ((hαo.mem (hT hxT)).isTransitive.mem_trans hvy hyx)
    refine ⟨hfx, ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨?_, ?_⟩⟩
    · intro z hz w hw
      obtain ⟨x, hx⟩ := mem_ran.mp hz
      have hxT : x ∈ T := hf.2.1 ▸ mem_dom.mpr ⟨z, hx⟩
      rw [show z = apply f x from (apply_eq_of_mem hf.1 hx).symm] at hw
      obtain ⟨y, hyT, _, rfl⟩ := hf.2.2.2 x hxT w hw
      exact mem_ran.mpr ⟨y, pair_apply_mem hf.1 (hf.2.1.symm ▸ hyT)⟩
    · intro z hz
      obtain ⟨x, hx⟩ := mem_ran.mp hz
      have hxT : x ∈ T := hf.2.1 ▸ mem_dom.mpr ⟨z, hx⟩
      rw [show z = apply f x from (apply_eq_of_mem hf.1 hx).symm]
      exact hfx x hxT
  have hdef_G : Definable2 W Good := by
    have hd : Definable2 W fun T f ↦
        (∀ p ∈ f, ∃ x ∈ T, ∃ y ∈ W, p = ZFSet.pair x y) ∧
        (∀ x ∈ T, ∃ y ∈ W, ZFSet.pair x y ∈ f) ∧
        (∀ x ∈ T, ∀ y₁ ∈ W, ∀ y₂ ∈ W, ZFSet.pair x y₁ ∈ f → ZFSet.pair x y₂ ∈ f → y₁ = y₂) ∧
        (∀ x ∈ T, ∀ y ∈ T, y ∈ x →
          ∀ fx ∈ W, ∀ fy ∈ W, ZFSet.pair x fx ∈ f → ZFSet.pair y fy ∈ f → fy ∈ fx) ∧
        (∀ x ∈ T, ∀ fx ∈ W, ZFSet.pair x fx ∈ f →
          ∀ z ∈ fx, ∃ y ∈ T, y ∈ x ∧ ZFSet.pair y z ∈ f) := by zfdef
    exact hd.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨hsub, htot, hfn, hmono, hdown⟩
        have hisf : IsFunction (ρ 1) :=
          ⟨fun p hp ↦ let ⟨x, _, y, _, he⟩ := hsub p hp; ⟨x, y, he⟩,
           fun x y₁ y₂ h1 h2 ↦ by
             obtain ⟨x', hx', _, _, he⟩ := hsub _ h1
             have hxT : x ∈ ρ 0 := (ZFSet.pair_inj.mp he).1 ▸ hx'
             have h1m := TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, h1⟩)
             have h2m := TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, h2⟩)
             exact hfn x hxT y₁ h1m y₂ h2m h1 h2⟩
        have hdom : dom (ρ 1) = ρ 0 := ZFSet.ext fun x ↦
          ⟨fun hx ↦ let ⟨y, hp⟩ := mem_dom.mp hx
              let ⟨x', hx', _, _, he⟩ := hsub _ hp; (ZFSet.pair_inj.mp he).1 ▸ hx',
           fun hx ↦ let ⟨y, _, hp⟩ := htot x hx; mem_dom.mpr ⟨y, hp⟩⟩
        refine ⟨hisf, hdom, fun x hx y hy hyx ↦ ?_, fun x hx z hz ↦ ?_⟩
        · have hfx := pair_apply_mem hisf (hdom.symm ▸ hx)
          have hfy := pair_apply_mem hisf (hdom.symm ▸ hy)
          exact hmono x hx y hy hyx _ (apply_mem (hρ 1) (TransitiveModel.trans (hρ 0) hx))
            _ (apply_mem (hρ 1) (TransitiveModel.trans (hρ 0) hy)) hfx hfy
        · have hfx := pair_apply_mem hisf (hdom.symm ▸ hx)
          obtain ⟨y, hy, hyx, hyz⟩ := hdown x hx _
            (apply_mem (hρ 1) (TransitiveModel.trans (hρ 0) hx)) hfx z hz
          exact ⟨y, hy, hyx, apply_eq_of_mem hisf hyz⟩
      · rintro ⟨hisf, hdom, hmono, hdown⟩
        refine ⟨fun p hp ↦ by
            obtain ⟨x, y, rfl⟩ := hisf.1 p hp
            exact ⟨x, hdom ▸ mem_dom.mpr ⟨y, hp⟩, y,
              TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hp⟩), rfl⟩,
          fun x hx ↦ let ⟨y, hp⟩ := mem_dom.mp (hdom.symm ▸ hx)
            ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hp⟩), hp⟩,
          fun _ _ _ _ _ _ h1 h2 ↦ hisf.2 _ _ _ h1 h2,
          fun x hx y hy hyx fx _ fy _ hfx hfy ↦ by
            rw [← apply_eq_of_mem hisf hfx, ← apply_eq_of_mem hisf hfy]
            exact hmono x hx y hy hyx,
          fun x hx fx _ hfx z hz ↦ by
            rw [← apply_eq_of_mem hisf hfx] at hz
            obtain ⟨y, hy, hyx, hyz⟩ := hdown x hx z hz
            exact ⟨y, hy, hyx, hyz ▸ pair_apply_mem hisf (hdom.symm ▸ hy)⟩⟩
  have hex_all : ∀ β, β ∈ W → β.IsOrdinal → β ⊆ α →
      ∃ f ∈ W, Good (S ∩ β) f := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβm hβo hβα
      have hT_sub : S ∩ β ⊆ α := fun _ hx ↦ hβα (ZFSet.mem_inter.mp hx).2
      have hP : Definable2 W fun δ f ↦ ∃ T ∈ W, T = S ∩ δ ∧ Good T f := by
        have hcap : Definable2 W fun T δ ↦ ∀ z ∈ W, z ∈ T ↔ z ∈ S ∧ z ∈ δ := by zfdef
        have hd : Definable2 W fun δ f ↦ ∃ T ∈ W, (∀ z ∈ W, z ∈ T ↔ z ∈ S ∧ z ∈ δ) ∧ Good T f :=
          by zfdef [hcap, hdef_G]
        exact hd.of_iff fun ρ _ ↦ exists_congr fun T ↦ and_congr_right fun hTM ↦
          and_congr_left fun _ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ W
              · exact (h z hz).trans ZFSet.mem_inter.symm
              · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hTM h')).elim,
                  fun h' ↦ (hz (TransitiveModel.trans hSm (ZFSet.mem_inter.mp h').1)).elim⟩,
            fun he z _ ↦ by rw [he, ZFSet.mem_inter]⟩
      have hfun : ∀ δ ∈ β, ∃! f, f ∈ W ∧ ∃ T ∈ W, T = S ∩ δ ∧ Good T f := fun δ hδ ↦ by
        have hδm : δ ∈ W := TransitiveModel.trans hβm hδ
        have hδo := hβo.mem hδ
        have hδsub : δ ⊆ α := fun _ hx ↦ hβα (hβo.isTransitive δ hδ hx)
        obtain ⟨f, hfm, hfG⟩ := ih δ hδ hδm hδo hδsub
        refine ⟨f, ⟨hfm, S ∩ δ, inter_mem hSm hδm, rfl, hfG⟩, fun g ⟨_, T, _, hTe, hgG⟩ ↦ ?_⟩
        subst hTe; exact hG_uniq (fun _ hx ↦ hδsub (ZFSet.mem_inter.mp hx).2) hgG hfG
      obtain ⟨F, hFm, hF⟩ := replacement_of_definable hP hβm hfun
      let U := ZFSet.sUnion F
      have hUm : U ∈ W := sUnion_mem hFm
      have hU_mem : ∀ {δ f}, δ ∈ β → (∃ T ∈ W, T = S ∩ δ ∧ Good T f) → f ∈ W → f ∈ F :=
        fun {δ f} hδ hex hfm ↦ (hF f).mpr ⟨hfm, δ, hδ, hex⟩
      have hU_good_lt : ∀ δ ∈ β, ∃ f ∈ F, Good (S ∩ δ) f := fun δ hδ ↦ by
        have hδm : δ ∈ W := TransitiveModel.trans hβm hδ
        obtain ⟨f, hfm, hfG⟩ := ih δ hδ hδm (hβo.mem hδ)
          (fun _ hx ↦ hβα (hβo.isTransitive δ hδ hx))
        exact ⟨f, hU_mem hδ ⟨S ∩ δ, inter_mem hSm hδm, rfl, hfG⟩ hfm, hfG⟩
      have hU_pair_compat : ∀ f₁ ∈ F, ∀ f₂ ∈ F,
          ∃ δ₁ ∈ β, ∃ δ₂ ∈ β, Good (S ∩ δ₁) f₁ ∧ Good (S ∩ δ₂) f₂ ∧
            (f₁ ⊆ f₂ ∨ f₂ ⊆ f₁) := fun f₁ hf₁ f₂ hf₂ ↦ by
        obtain ⟨_, δ₁, hδ₁, _, _, rfl, hg₁⟩ := (hF f₁).mp hf₁
        obtain ⟨_, δ₂, hδ₂, _, _, rfl, hg₂⟩ := (hF f₂).mp hf₂
        have hd : ∀ {a b}, a ∈ β → b ∈ β → a ⊆ b →
            ∀ x ∈ S ∩ a, ∀ y ∈ S ∩ b, y ∈ x → y ∈ S ∩ a := fun {a b} ha _ _ x hx y hy hyx ↦
          ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hy).1,
            (hβo.mem ha).isTransitive.mem_trans hyx (ZFSet.mem_inter.mp hx).2⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous (hβo.mem hδ₁) (hβo.mem hδ₂) with h | rfl | h
        · have hsub : δ₁ ⊆ δ₂ := fun _ hx ↦ (hβo.mem hδ₂).isTransitive δ₁ h hx
          exact ⟨δ₁, hδ₁, δ₂, hδ₂, hg₁, hg₂, .inl (hG_compat
            (fun _ hx ↦ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hx).1,
              hsub (ZFSet.mem_inter.mp hx).2⟩)
            (fun _ hx ↦ hβα (hβo.isTransitive δ₂ hδ₂ (ZFSet.mem_inter.mp hx).2))
            (hd hδ₁ hδ₂ hsub) hg₁ hg₂)⟩
        · exact ⟨δ₁, hδ₁, δ₁, hδ₁, hg₁, hg₂, .inl (hG_uniq
            (fun _ hx ↦ hβα (hβo.isTransitive δ₁ hδ₁ (ZFSet.mem_inter.mp hx).2))
            hg₁ hg₂).subset⟩
        · have hsub : δ₂ ⊆ δ₁ := fun _ hx ↦ (hβo.mem hδ₁).isTransitive δ₂ h hx
          exact ⟨δ₁, hδ₁, δ₂, hδ₂, hg₁, hg₂, .inr (hG_compat
            (fun _ hx ↦ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hx).1,
              hsub (ZFSet.mem_inter.mp hx).2⟩)
            (fun _ hx ↦ hβα (hβo.isTransitive δ₁ hδ₁ (ZFSet.mem_inter.mp hx).2))
            (hd hδ₂ hδ₁ hsub) hg₂ hg₁)⟩
      have hU_fn : IsFunction U :=
        ⟨fun p hp ↦ by
            obtain ⟨f, hf, hpf⟩ := ZFSet.mem_sUnion.mp hp
            obtain ⟨_, _, _, _, _, rfl, hg⟩ := (hF f).mp hf
            exact hg.1.1 p hpf,
         fun x y₁ y₂ h1 h2 ↦ by
            obtain ⟨f₁, hf₁, hp1⟩ := ZFSet.mem_sUnion.mp h1
            obtain ⟨f₂, hf₂, hp2⟩ := ZFSet.mem_sUnion.mp h2
            obtain ⟨_, _, _, _, hg₁, hg₂, hsub⟩ := hU_pair_compat f₁ hf₁ f₂ hf₂
            rcases hsub with h | h
            · exact hg₂.1.2 x y₁ y₂ (h hp1) hp2
            · exact hg₁.1.2 x y₁ y₂ hp1 (h hp2)⟩
      -- Note `dom U = ⋃_{δ ∈ β} (S ∩ δ)`.
      let T₀ := dom U
      have hT₀_sub : T₀ ⊆ S ∩ β := fun x hx ↦ by
        obtain ⟨y, hp⟩ := mem_dom.mp hx
        obtain ⟨f, hf, hpf⟩ := ZFSet.mem_sUnion.mp hp
        obtain ⟨_, δ, hδ, _, _, rfl, hg⟩ := (hF f).mp hf
        have hxd := ZFSet.mem_inter.mp (hg.2.1 ▸ mem_dom.mpr ⟨y, hpf⟩)
        exact ZFSet.mem_inter.mpr ⟨hxd.1, hβo.isTransitive δ hδ hxd.2⟩
      have hT₀_G : Good T₀ U :=
        ⟨hU_fn, rfl,
          fun x hx y hy hyx ↦ by
            obtain ⟨f₁, hf₁, hp1⟩ := ZFSet.mem_sUnion.mp (pair_apply_mem hU_fn hx)
            obtain ⟨f₂, hf₂, hp2⟩ := ZFSet.mem_sUnion.mp (pair_apply_mem hU_fn hy)
            obtain ⟨δ₁, hδ₁, δ₂, hδ₂, hg₁, hg₂, hsub⟩ := hU_pair_compat f₁ hf₁ f₂ hf₂
            rcases hsub with h | h
            · have hfx := (apply_eq_of_mem hU_fn (ZFSet.mem_sUnion.mpr ⟨f₂, hf₂, h hp1⟩)).trans
                (apply_eq_of_mem hg₂.1 (h hp1)).symm
              have hfy := (apply_eq_of_mem hU_fn (ZFSet.mem_sUnion.mpr ⟨f₂, hf₂, hp2⟩)).trans
                (apply_eq_of_mem hg₂.1 hp2).symm
              rw [hfx, hfy]
              exact hg₂.2.2.1 x (hg₂.2.1 ▸ mem_dom.mpr ⟨_, h hp1⟩)
                y (hg₂.2.1 ▸ mem_dom.mpr ⟨_, hp2⟩) hyx
            · have hfx := (apply_eq_of_mem hU_fn (ZFSet.mem_sUnion.mpr ⟨f₁, hf₁, hp1⟩)).trans
                (apply_eq_of_mem hg₁.1 hp1).symm
              have hfy := (apply_eq_of_mem hU_fn (ZFSet.mem_sUnion.mpr ⟨f₁, hf₁, h hp2⟩)).trans
                (apply_eq_of_mem hg₁.1 (h hp2)).symm
              rw [hfx, hfy]
              exact hg₁.2.2.1 x (hg₁.2.1 ▸ mem_dom.mpr ⟨_, hp1⟩)
                y (hg₁.2.1 ▸ mem_dom.mpr ⟨_, h hp2⟩) hyx,
          fun x hx z hz ↦ by
            obtain ⟨f, hf, hpf⟩ := ZFSet.mem_sUnion.mp (pair_apply_mem hU_fn hx)
            obtain ⟨_, _, _, _, _, rfl, hg⟩ := (hF f).mp hf
            have hxT := hg.2.1 ▸ mem_dom.mpr ⟨_, hpf⟩
            have hfx := (apply_eq_of_mem hU_fn (ZFSet.mem_sUnion.mpr ⟨f, hf, hpf⟩)).trans
              (apply_eq_of_mem hg.1 hpf).symm
            rw [hfx] at hz
            obtain ⟨y, hyT, hyx, hyz⟩ := hg.2.2.2 x hxT z hz
            have hpy : ZFSet.pair y z ∈ U :=
              ZFSet.mem_sUnion.mpr ⟨f, hf, hyz ▸ pair_apply_mem hg.1 (hg.2.1.symm ▸ hyT)⟩
            exact ⟨y, mem_dom.mpr ⟨z, hpy⟩, hyx, apply_eq_of_mem hU_fn hpy⟩⟩
      -- Every element `γ ∈ S ∩ β` not in `T₀` must satisfy `β = succ γ`!
      by_cases hfull : T₀ = S ∩ β
      · exact ⟨U, hUm, hfull ▸ hT₀_G⟩
      · obtain ⟨γ, hγ, hγnot⟩ : ∃ γ ∈ S ∩ β, γ ∉ T₀ := by
          by_contra hno; push Not at hno
          exact hfull (ZFSet.ext fun x ↦ ⟨fun hx ↦ hT₀_sub hx, hno x⟩)
        have hγβ := (ZFSet.mem_inter.mp hγ).2
        have hT₀_eq : T₀ = S ∩ γ := ZFSet.ext fun x ↦ ⟨fun hx ↦ by
            have hxs := (ZFSet.mem_inter.mp (hT₀_sub hx)).1
            have hxβ := (ZFSet.mem_inter.mp (hT₀_sub hx)).2
            rcases ZFSet.IsOrdinal.mem_trichotomous (hβo.mem hxβ) (hβo.mem hγβ) with hlt | rfl | hgt
            · exact ZFSet.mem_inter.mpr ⟨hxs, hlt⟩
            · exact (hγnot hx).elim
            · obtain ⟨f, hf, hpf⟩ := ZFSet.mem_sUnion.mp (pair_apply_mem hU_fn hx)
              obtain ⟨_, δ, hδ, _, _, rfl, hg⟩ := (hF f).mp hf
              have hxδ := (ZFSet.mem_inter.mp (hg.2.1 ▸ mem_dom.mpr ⟨_, hpf⟩)).2
              have hγδ := (hβo.mem hδ).isTransitive.mem_trans hgt hxδ
              have hγf : γ ∈ dom f := hg.2.1.symm ▸ ZFSet.mem_inter.mpr
                ⟨(ZFSet.mem_inter.mp hγ).1, hγδ⟩
              obtain ⟨w, hw⟩ := mem_dom.mp hγf
              exact (hγnot (mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨f, hf, hw⟩⟩)).elim,
          fun hx ↦ by
            obtain ⟨f, hf, hfG⟩ := hU_good_lt γ hγβ
            obtain ⟨w, hw⟩ := mem_dom.mp (hfG.2.1.symm ▸ hx)
            exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨f, hf, hw⟩⟩⟩
        have hβ_eq : S ∩ β = insert γ T₀ := ZFSet.ext fun x ↦ by
          rw [ZFSet.mem_insert_iff, hT₀_eq, ZFSet.mem_inter, ZFSet.mem_inter]
          constructor
          · rintro ⟨hxs, hxβ⟩
            rcases ZFSet.IsOrdinal.mem_trichotomous (hβo.mem hxβ) (hβo.mem hγβ) with hlt | rfl | hgt
            · exact .inr ⟨hxs, hlt⟩
            · exact .inl rfl
            · obtain ⟨f, hf, hfG⟩ := hU_good_lt x hxβ
              exact (hγnot (by
                obtain ⟨w, hw⟩ := mem_dom.mp (hfG.2.1.symm ▸ ZFSet.mem_inter.mpr
                  ⟨(ZFSet.mem_inter.mp hγ).1, hgt⟩)
                exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨f, hf, hw⟩⟩)).elim
          · rintro (rfl | ⟨hxs, hxγ⟩)
            · exact ⟨(ZFSet.mem_inter.mp hγ).1, hγβ⟩
            · exact ⟨hxs, hβo.isTransitive γ hγβ hxγ⟩
        have hnot_dom : ∀ y, ZFSet.pair γ y ∉ U := fun y hy ↦ hγnot (mem_dom.mpr ⟨y, hy⟩)
        let U' := insert (ZFSet.pair γ (ran U)) U
        have hU'm : U' ∈ W :=
          insert_mem (pair_mem (TransitiveModel.trans hβm hγβ) (ran_mem hUm)) hUm
        have hU'fn : IsFunction U' :=
          ⟨fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim (fun he ↦ ⟨γ, ran U, he⟩) (hU_fn.1 p),
           fun x y₁ y₂ h1 h2 ↦ by
             rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
               rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
             · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
             · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hnot_dom y₂ h2').elim
             · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hnot_dom y₁ h1').elim
             · exact hU_fn.2 x y₁ y₂ h1' h2'⟩
        have hU'_dom : dom U' = S ∩ β := by
          rw [hβ_eq]; ext x; rw [mem_dom, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨y, hy⟩
            rcases ZFSet.mem_insert_iff.mp hy with he | hm
            · exact .inl (ZFSet.pair_inj.mp he).1
            · exact .inr (mem_dom.mpr ⟨y, hm⟩)
          · rintro (rfl | hx)
            · exact ⟨ran U, ZFSet.mem_insert_iff.mpr (.inl rfl)⟩
            · obtain ⟨y, hy⟩ := mem_dom.mp hx
              exact ⟨y, ZFSet.mem_insert_iff.mpr (.inr hy)⟩
        have hU'_app_γ : apply U' γ = ran U :=
          apply_eq_of_mem hU'fn (ZFSet.mem_insert_iff.mpr (.inl rfl))
        have hU'_app_old : ∀ x ∈ T₀, apply U' x = apply U x := fun x hx ↦
          apply_eq_of_mem hU'fn (ZFSet.mem_insert_iff.mpr (.inr (pair_apply_mem hU_fn hx)))
        refine ⟨U', hU'm, hU'fn, hU'_dom, fun x hx y hy hyx ↦ ?_, fun x hx z hz ↦ ?_⟩
        · rw [hβ_eq, ZFSet.mem_insert_iff] at hx hy
          rcases hx with rfl | hx <;> rcases hy with rfl | hy
          · exact (ZFSet.mem_irrefl _ hyx).elim
          · rw [hU'_app_γ, hU'_app_old y hy]
            exact mem_ran.mpr ⟨y, pair_apply_mem hU_fn hy⟩
          · rw [hT₀_eq] at hx
            exact (ZFSet.mem_irrefl _
              ((hβo.mem hγβ).isTransitive.mem_trans hyx (ZFSet.mem_inter.mp hx).2)).elim
          · rw [hU'_app_old x hx, hU'_app_old y hy]
            exact hT₀_G.2.2.1 x hx y hy hyx
        · rw [hβ_eq, ZFSet.mem_insert_iff] at hx
          rcases hx with rfl | hx
          · rw [hU'_app_γ] at hz
            obtain ⟨y, hy⟩ := mem_ran.mp hz
            have hyT : y ∈ T₀ := mem_dom.mpr ⟨z, hy⟩
            exact ⟨y, hβ_eq.symm ▸ ZFSet.mem_insert_iff.mpr (.inr hyT),
              (ZFSet.mem_inter.mp (hT₀_eq ▸ hyT)).2,
              (hU'_app_old y hyT).trans (apply_eq_of_mem hU_fn hy)⟩
          · rw [hU'_app_old x hx] at hz
            obtain ⟨y, hyT, hyx, hyz⟩ := hT₀_G.2.2.2 x hx z hz
            exact ⟨y, hβ_eq.symm ▸ ZFSet.mem_insert_iff.mpr (.inr hyT), hyx,
              (hU'_app_old y hyT).trans hyz⟩
  obtain ⟨π, hπm, hπG⟩ := hex_all α hαm hαo (fun _ h ↦ h)
  have hSα : S ∩ α = S := ZFSet.ext fun x ↦ by
    rw [ZFSet.mem_inter]; exact ⟨And.left, fun hx ↦ ⟨hx, hSsub hx⟩⟩
  rw [hSα] at hπG
  refine ⟨ran π, ran_mem hπm, (hG_ord hSsub hπG).2, π, hπm,
    ⟨fun p hp ↦ by
        obtain ⟨x, y, rfl⟩ := hπG.1.1 p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hπG.2.1 ▸ mem_dom.mpr ⟨y, hp⟩, mem_ran.mpr ⟨x, hp⟩⟩,
      fun x hx ↦ let ⟨y, hp⟩ := mem_dom.mp (hπG.2.1.symm ▸ hx)
        ⟨y, hp, fun y' hy' ↦ hπG.1.2 x y' y hy' hp⟩⟩,
    fun x hx y hy ↦ ⟨fun hxy ↦ hπG.2.2.1 y hy x hx hxy, fun hlt ↦ by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem (hSsub hx)) (hαo.mem (hSsub hy)) with
        h | rfl | h
      · exact h
      · exact (ZFSet.mem_irrefl _ hlt).elim
      · exact (ZFSet.mem_irrefl _
          (((hG_ord hSsub hπG).1 y hy).isTransitive.mem_trans (hπG.2.2.1 x hx y hy h) hlt)).elim⟩,
    fun γ hγ ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hγ
      exact ⟨x, hπG.2.1 ▸ mem_dom.mpr ⟨γ, hx⟩, apply_eq_of_mem hπG.1 hx⟩⟩

set_option maxHeartbeats 400000 in
-- Reflecting the 5-quantifier Borel-eval witness and checking `d0f_borelEval`
-- over `H_θ` exceeds the default 200k heartbeat limit during elaboration.
set_option linter.longDeclaration false in
/-- Generic helper: build a countable-support Borel eval witness for a nice `P`-name `τ`
inside `N ≺ H(θ)^M` using `HasCCC M P` and `exists_formula_d0f_forces_H d0f_borelEval`. -/
theorem exists_borel_eval_names_in_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P)
    {θ N X τ : ZFSet.{u}} {l : ℕ} (hl : 0 < l)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hXN : X ∈ N) (hXsub : X ⊆ cantorRealsIn M.carrier)
    (hτN : τ ∈ N) (hτ_is : IsName P.P τ)
    (hτ_sub : ∀ G, ∀ _hG : IsGeneric P G, val G τ ⊆ tuples M.carrier X (zfNat l))
    (hτ_borel : ∀ G, ∀ hG : IsGeneric P G,
      val G τ ∈ borel (M.extend P hG).carrier X (zfNat l)) :
    ∃ A ∈ N, A ⊆ P.P ∧ P.IsAntichain A ∧ IsCountableIn M.carrier A ∧
      (∀ q ∈ P.P, ∃ r ∈ A, P.Compat q r) ∧
      ∀ r ∈ A, ∃ α ∈ N, ∃ σ_C ∈ N, ∃ σ_D ∈ N, ∃ σ_rk ∈ N,
        α.IsOrdinal ∧ α ∈ aleph1In M.carrier ∧
        IsName P.P σ_C ∧ IsName P.P σ_D ∧ IsName P.P σ_rk ∧
        σ_C ⊆ ZFSet.prod (dom (check P.one (codeBase (zfNat l)))) P.P ∧
        σ_D ⊆ ZFSet.prod (dom (check P.one (finSeqs ZFSet.omega.{u}))) P.P ∧
        σ_rk ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α))) P.P ∧
        IsCountableIn M.carrier (ran σ_C) ∧
        IsCountableIn M.carrier (ran σ_D) ∧
        IsCountableIn M.carrier (ran σ_rk) ∧
        ∀ G, ∀ hG : IsGeneric P G, r ∈ G →
          ∃ E ∈ (M.extend P hG).carrier,
            IsBorelEvalData (W := (M.extend P hG).carrier) l X
              (val G σ_C) (val G σ_D) (val G σ_rk) E (val G τ) α := by
  let H := heredCardLtIn M.carrier θ
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH := hEl.1 hPN; have hLH := hEl.1 hLN; have h1H := hEl.1 h1N
  have hXH := hEl.1 hXN; have hτH := hEl.1 hτN
  have hXm : X ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  have hτm : τ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase.{u} (zfNat l) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN l
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_N_fa hθM hθReg hωθ hEl h0N hωN
  have hαH_1 : aleph1In M.carrier ∈ H := aleph1In_mem_heredCardLtIn hθM hθReg.1 h1θ
  -- Helper: `HasInjectionIn M.carrier (ρ ix) (ρ iω)` is an `HThetaFormula`.
  have hcnt_f : ∀ (ix iω : ℕ), HThetaFormula M.carrier θ fun ρ ↦
      HasInjectionIn M.carrier (ρ ix) (ρ iω) := fun ix iω ↦ by
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        ∃ f ∈ H,
          (∀ p ∈ f, ∃ a ∈ ρ ix, ∃ b ∈ ρ iω, p = ZFSet.pair a b) ∧
          (∀ a ∈ ρ ix, ∃ b ∈ ρ iω, ZFSet.pair a b ∈ f ∧
            ∀ b' ∈ ρ iω, ZFSet.pair a b' ∈ f → b' = b) ∧
          ∀ a₁ ∈ ρ ix, ∀ a₂ ∈ ρ ix, ∀ b ∈ ρ iω,
            ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂ := by
      have h1 : HThetaFormula M.carrier θ fun ρ ↦
          ∀ p ∈ ρ 0, ∃ a ∈ ρ (ix + 1), ∃ b ∈ ρ (iω + 1), p = ZFSet.pair a b :=
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).imp
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (ix + 3))).and
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (iω + 4))).and
              (HThetaFormula.eq (HThetaTerm.var 2)
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            exact forall_congr' fun p ↦ ⟨fun h hp ↦ by
                obtain ⟨a, _, ha, b, _, hb, he⟩ := h (hH _ (hρ 0) hp) hp; exact ⟨a, ha, b, hb, he⟩,
              fun h _ hp ↦ let ⟨a, ha, b, hb, he⟩ := h hp
                ⟨a, hH _ (hρ (ix + 1)) ha, ha, b, hH _ (hρ (iω + 1)) hb, hb, he⟩⟩
      have h2 : HThetaFormula M.carrier θ fun ρ ↦
          ∀ a ∈ ρ (ix + 1), ∃ b ∈ ρ (iω + 1), ZFSet.pair a b ∈ ρ 0 ∧
            ∀ b' ∈ ρ (iω + 1), ZFSet.pair a b' ∈ ρ 0 → b' = b :=
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (ix + 2))).imp
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (iω + 3))).and
            ((HThetaFormula.mem
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                (HThetaTerm.var 2)).and
              (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0)
                  (HThetaTerm.var (iω + 4))).imp
                ((HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
                    (HThetaTerm.var 3)).imp
                  (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1)))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            exact forall_congr' fun a ↦ ⟨fun h ha ↦ by
                obtain ⟨b, _, hb, hm, hu⟩ := h (hH _ (hρ (ix + 1)) ha) ha
                exact ⟨b, hb, hm, fun b' hb' hm' ↦ hu b' (hH _ (hρ (iω + 1)) hb') hb' hm'⟩,
              fun h _ ha ↦ let ⟨b, hb, hm, hu⟩ := h ha
                ⟨b, hH _ (hρ (iω + 1)) hb, hb, hm, fun b' _ hb' hm' ↦ hu b' hb' hm'⟩⟩
      have h3 : HThetaFormula M.carrier θ fun ρ ↦
          ∀ a₁ ∈ ρ (ix + 1), ∀ a₂ ∈ ρ (ix + 1), ∀ b ∈ ρ (iω + 1),
            ZFSet.pair a₁ b ∈ ρ 0 → ZFSet.pair a₂ b ∈ ρ 0 → a₁ = a₂ :=
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (ix + 2))).imp
          (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (ix + 3))).imp
            (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var (iω + 4))).imp
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
                  (HThetaTerm.var 3)).imp
                ((HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (HThetaTerm.var 3)).imp
                  (HThetaFormula.eq (HThetaTerm.var 2) (HThetaTerm.var 1)))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            exact forall_congr' fun a₁ ↦ ⟨fun h ha₁ ↦
                fun a₂ ha₂ b hb h1 h2 ↦
                  h (hH _ (hρ (ix + 1)) ha₁) ha₁ a₂ (hH _ (hρ (ix + 1)) ha₂) ha₂
                    b (hH _ (hρ (iω + 1)) hb) hb h1 h2,
              fun h _ ha₁ a₂ _ ha₂ b _ hb h1 h2 ↦ h ha₁ a₂ ha₂ b hb h1 h2⟩
      exact (HThetaFormula.ex (h1.and (h2.and h3))).of_iff fun _ _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ by simp only [envCons_zero, envCons_succ]
    exact hR.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨f, hfH, hs, ht, hi⟩
        exact ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, ⟨fun p hp ↦ by
            obtain ⟨a, ha, b, hb, he⟩ := hs p hp
            exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          fun a ha ↦ let ⟨b, _, hm, hu⟩ := ht a ha
            ⟨b, hm, fun b' hb' ↦ by
              obtain ⟨_, _, _, hb'', he⟩ := hs _ hb'
              exact hu b' ((ZFSet.pair_inj.mp he).2 ▸ hb'') hb'⟩⟩, hi⟩
      · rintro ⟨f, hfm, hff, hi⟩
        have hfH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfm
          (prod_mem_heredCardLtIn hθM hθReg hωθ (hρ ix) (hρ iω)) hff.1
        exact ⟨f, hfH,
          fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hp); ⟨a, ha, b, hb, he⟩,
          fun a ha ↦ let ⟨b, hm, hu⟩ := hff.2 a ha
            ⟨b, (ZFSet.pair_mem_prod.mp (hff.1 hm)).2, hm, fun b' _ hb' ↦ hu b' hb'⟩, hi⟩
  -- Witness `snocGraph ∈ N`.
  have hsnocH : snocGraph.{u} ∈ H := snocGraph_mem_H hθM hθReg hωθ
  have hsnocN : snocGraph.{u} ∈ N := by
    have hsn_t : ∀ (ts tk : (ℕ → ZFSet.{u}) → ZFSet.{u}),
        HThetaTerm M.carrier θ ts → HThetaTerm M.carrier θ tk →
        HThetaTerm M.carrier θ (fun ρ ↦ snocSeq (ts ρ) (tk ρ)) := fun ts tk hs hk ↦
      (HThetaTerm.insert hθM hθReg hωθ
        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 hs) hk) hs).of_eq
        fun _ _ ↦ rfl
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        (∀ z ∈ ρ 0, ∃ s ∈ ρ 1, ∃ k ∈ ρ 2, z = ZFSet.pair (ZFSet.pair s k) (snocSeq s k)) ∧
        (∀ s ∈ ρ 1, ∀ k ∈ ρ 2, ZFSet.pair (ZFSet.pair s k) (snocSeq s k) ∈ ρ 0) :=
      ((HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).imp
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 5)).and
              (HThetaFormula.eq (HThetaTerm.var 2)
                (HThetaTerm.pair hθM hθReg hωθ
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                  (hsn_t _ _ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))))).and
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).imp
          (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).imp
            (HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                (hsn_t _ _ (HThetaTerm.var 1) (HThetaTerm.var 0)))
              (HThetaTerm.var 2))))))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine and_congr ?_ ?_
        · exact forall_congr' fun z ↦ ⟨fun h hz ↦ by
              obtain ⟨s, _, hs, k, _, hk, he⟩ := h (hH _ (hρ 0) hz) hz; exact ⟨s, hs, k, hk, he⟩,
            fun h _ hz ↦ let ⟨s, hs, k, hk, he⟩ := h hz
              ⟨s, hH _ (hρ 1) hs, hs, k, hH _ (hρ 2) hk, hk, he⟩⟩
        · exact forall_congr' fun s ↦ ⟨fun h hs k hk ↦
              h (hH _ (hρ 1) hs) hs k (hH _ (hρ 2) hk) hk,
            fun h _ hs k _ hk ↦ h hs k hk⟩
    exact (elem_witness_of_HTheta hθM hθReg hωθ hEl hR
      (l := [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption) ⟨∅, h0N⟩
      ⟨snocGraph.{u}, hsnocH, by
          dsimp only [envCons_zero, envCons_succ, envOfList]
          exact ⟨fun z hz ↦ let ⟨_, s, hs, k, hk, he⟩ := ZFSet.mem_sep.mp hz; ⟨s, hs, k, hk, he⟩,
            fun s hs k hk ↦ (mem_snocGraph hs hk).mpr rfl⟩⟩).elim fun w ⟨hwN, ha, hb⟩ ↦ by
      dsimp only [envCons_zero, envCons_succ, envOfList] at ha hb
      have he : w = snocGraph.{u} := ZFSet.ext fun z ↦
        ⟨fun hz ↦ let ⟨s, hs, k, hk, he'⟩ := ha z hz; he' ▸ (mem_snocGraph hs hk).mpr rfl,
         fun hz ↦ let ⟨_, s, hs, k, hk, he'⟩ := ZFSet.mem_sep.mp hz; he' ▸ hb s hs k hk⟩
      exact he ▸ hwN
  -- Obtain `φ_f : ZFFormula` for `d0f_borelEval.Forces`.
  obtain ⟨φ_f, hφ_f⟩ := exists_formula_d0f_forces_H (M := M.carrier) d0f_borelEval
  have hdense : ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧
      ∃ α ∈ aleph1In M.carrier, α.IsOrdinal ∧
      ∃ σ_C ∈ H, ∃ σ_D ∈ H, ∃ σ_rk ∈ H, ∃ σ_E ∈ H,
        IsName P.P σ_C ∧ IsName P.P σ_D ∧ IsName P.P σ_rk ∧ IsName P.P σ_E ∧
        σ_C ⊆ ZFSet.prod (dom (check P.one (codeBase (zfNat l)))) P.P ∧
        σ_D ⊆ ZFSet.prod (dom (check P.one (finSeqs ZFSet.omega.{u}))) P.P ∧
        σ_rk ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α))) P.P ∧
        σ_E ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u})
          (tuples M.carrier X (zfNat l))))) P.P ∧
        HasAntichainFibers P (codeBase (zfNat l)) σ_C ∧
        HasAntichainFibers P (finSeqs ZFSet.omega.{u}) σ_D ∧
        HasAntichainFibers P (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) σ_rk ∧
        d0f_borelEval.Forces P r (fun
          | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
          | 5 => check P.one α | 6 => check P.one (zfNat l)
          | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
          | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
          | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
          | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
          | _ => check P.one (tuples M.carrier X (zfNat l))) := by
    intro q hq
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    let W := (M.extend P hG).carrier
    have hXW : X ∈ W := subset_genericExtension P hG.one_mem hXm
    have hXsubW : X ⊆ cantorRealsIn W := fun x hx ↦ by
      obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.mp (hXsub hx)
      exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P hG.one_mem hxm, hxf⟩
    have h0l : (∅ : ZFSet.{u}) ∈ zfNat.{u} l := by
      change zfNat.{u} 0 ∈ zfNat.{u} l; exact zfNat_mem_iff.mpr hl
    have hrealW : ∀ t ∈ tuples W X (zfNat l), apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} :=
      fun t ht ↦ by
        have htf := (mem_tuples hXW (zfNat_mem_omega l)).mp ht
        have h0f := (mem_cantorRealsIn.mp (hXsubW (apply_mem_codomain htf h0l))).2
        exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
          (apply_mem_codomain h0f (zfNat_mem_omega 0))
    obtain ⟨C, hCm, hEv⟩ := exists_code_of_borel hXW (zfNat_mem_omega l) h0l hrealW (hτ_borel G hG)
    obtain ⟨D, hDm, rk₀, hrk₀m, E, hEm, α₀, hα₀m, hα₀o, hbed₀⟩ :=
      isBorelEvalData_of_hasEval hXW hEv
    -- Collapse `ran rk₀ ⊆ α₀` to a countable ordinal `α ∈ aleph1In W = aleph1In M`.
    have hrk₀f := hbed₀.2.2.2.2.1
    have hSm : ran rk₀ ∈ W := ran_mem hrk₀m
    have hSsub : ran rk₀ ⊆ α₀ := fun γ hγ ↦ by
      obtain ⟨s, hs⟩ := mem_ran.mp hγ
      exact (ZFSet.pair_mem_prod.mp (hrk₀f.1 hs)).2
    obtain ⟨α, hαm, hαo, π, hπm, hπf, hπord, hπsurj⟩ :=
      collapse_ordinal_subset hα₀m hα₀o hSm hSsub
    have hαc : IsCountableIn W α := by
      have hDc : IsCountableIn W D :=
        isCountableIn_of_subset hDm (finSeqs_mem_of_mem omega_mem) hbed₀.2.1
          isCountableIn_finSeqs_omega
      have hSc : IsCountableIn W (ran rk₀) :=
        isCountableIn_of_hasSurjectionIn hSm hDm
          ⟨rk₀, hrk₀m,
            ⟨fun p hp ↦ by
                obtain ⟨s, hs, γ, _, he⟩ := ZFSet.mem_prod.mp (hrk₀f.1 hp)
                exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, he ▸ hp⟩⟩,
             hrk₀f.2⟩,
            fun γ hγ ↦ by
              obtain ⟨s, hs⟩ := mem_ran.mp hγ
              exact ⟨s, (ZFSet.pair_mem_prod.mp (hrk₀f.1 hs)).1, hs⟩⟩ hDc
      exact isCountableIn_of_hasSurjectionIn hαm hSm
        ⟨π, hπm, hπf, fun γ hγ ↦ by
          obtain ⟨x, hx, he⟩ := hπsurj γ hγ
          exact ⟨x, hx, he ▸ pair_apply_mem (isFunction_of_isFunc hπf)
            ((dom_eq_of_isFunc hπf).symm ▸ hx)⟩⟩ hSc
    have hα1 : α ∈ aleph1In M.carrier := by
      rw [← ccc_aleph1In_eq M P hccc hG]; exact mem_aleph1In_of_isCountableIn hαm hαo hαc
    let rk := ZFSet.pairSep (fun s γ ↦ s ∈ D ∧ γ = apply π (apply rk₀ s)) D α
    have hrkm : rk ∈ W := by
      have _ := hrk₀m; have _ := hπm
      exact pairSep_mem (by zfdef [def_app, app_mem]) hDm hαm
    have hrkf : ZFSet.IsFunc D α rk :=
      ⟨Filling.pairSep_subset, fun s hs ↦ by
        have hsr : apply rk₀ s ∈ ran rk₀ :=
          mem_ran.mpr ⟨s, pair_apply_mem (isFunction_of_isFunc hrk₀f)
            ((dom_eq_of_isFunc hrk₀f).symm ▸ hs)⟩
        have hpa : apply π (apply rk₀ s) ∈ α := apply_mem_codomain hπf hsr
        exact ⟨apply π (apply rk₀ s), Filling.pair_mem_pairSep.mpr ⟨hs, hpa, hs, rfl⟩,
          fun γ hγ ↦ (Filling.pair_mem_pairSep.mp hγ).2.2.2⟩⟩
    have hlt_rk : ∀ s ∈ D, ∀ s' ∈ D,
        (∃ γ₀ ∈ α₀, ∃ γ₀' ∈ γ₀, ZFSet.pair s γ₀ ∈ rk₀ ∧ ZFSet.pair s' γ₀' ∈ rk₀) →
        ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ rk ∧ ZFSet.pair s' γ' ∈ rk := by
      rintro s hs s' hs' ⟨γ₀, _, γ₀', hlt, hs₀, hs₀'⟩
      have hs0r : γ₀ ∈ ran rk₀ := mem_ran.mpr ⟨s, hs₀⟩
      have hs0'r : γ₀' ∈ ran rk₀ := mem_ran.mpr ⟨s', hs₀'⟩
      have h1 : apply rk₀ s = γ₀ := apply_eq_of_mem (isFunction_of_isFunc hrk₀f) hs₀
      have h2 : apply rk₀ s' = γ₀' := apply_eq_of_mem (isFunction_of_isFunc hrk₀f) hs₀'
      refine ⟨apply π γ₀, apply_mem_codomain hπf hs0r,
        apply π γ₀', (hπord γ₀' hs0'r γ₀ hs0r).mp hlt,
        Filling.pair_mem_pairSep.mpr ⟨hs, apply_mem_codomain hπf hs0r, hs, by rw [h1]⟩,
        Filling.pair_mem_pairSep.mpr ⟨hs', apply_mem_codomain hπf hs0'r, hs', by rw [h2]⟩⟩
    have hbed : IsBorelEvalData (W := W) l X C D rk E (val G τ) α :=
      ⟨hbed₀.1, hbed₀.2.1, hbed₀.2.2.1, hbed₀.2.2.2.1, hrkf, hbed₀.2.2.2.2.2.1,
        fun s hs ↦ (hbed₀.2.2.2.2.2.2.1 s hs).elim .inl fun h ↦ .inr
          (h.elim (fun ⟨hc, hsn, hr, hi⟩ ↦ .inl ⟨hc, hsn, hlt_rk s hs _ hsn hr, hi⟩)
            (fun ⟨hc, hch, hi⟩ ↦ .inr ⟨hc, fun k hk ↦
              ⟨(hch k hk).1, hlt_rk s hs _ (hch k hk).1 (hch k hk).2⟩, hi⟩)),
        hbed₀.2.2.2.2.2.2.2⟩
    -- Pull `C, D, rk, E` back to nice `P`-names in `H` (with antichain fibers for `C, D, rk`).
    have hpull : ∀ {U Y : ZFSet.{u}}, U ∈ H → Y ∈ W → Y ⊆ U →
        ∃ σ ∈ H, IsName P.P σ ∧ σ ⊆ ZFSet.prod (dom (check P.one U)) P.P ∧
          HasAntichainFibers P U σ ∧ val G σ = Y := by
      intro U Y hUH hYW hYU
      have hUm : U ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
      obtain ⟨τ₀, hτ₀m, hτ₀n, hτ₀e⟩ := hYW
      let τ₁ := ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ p ∈ P.P,
        z = ZFSet.pair (check P.one u) p ∧ ForcesMem P p (check P.one u) τ₀)
        (ZFSet.prod (dom (check P.one U)) P.P)
      have hτ₁m : τ₁ ∈ M.carrier := by
        have _ := P.P_mem; have _ := hUm; have _ := hτ₀m
        have hf := definable3_forcesMem P
        have hck := definable2_check (M := M.carrier) P.one_mem
        have hd : Definable1 M.carrier fun z ↦ ∃ u ∈ U, ∃ p ∈ P.P,
            ∃ cu ∈ M.carrier, cu = check P.one u ∧
            z = ZFSet.pair cu p ∧ ForcesMem P p cu τ₀ := by zfdef [hf, hck]
        exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦
          exists_congr fun p ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hz, hfm⟩ ↦ ⟨he ▸ hz, he ▸ hfm⟩,
             fun ⟨hz, hfm⟩ ↦ ⟨check P.one u, check_mem P.one_mem (TransitiveModel.trans hUm hu),
               rfl, hz, hfm⟩⟩)
          (prod_mem (dom_mem (check_mem P.one_mem hUm)) P.P_mem)
      have hτ₁n : IsName P.P τ₁ := isName_iff.mpr fun z hz ↦ by
        obtain ⟨_, u, _, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
        exact ⟨check P.one u, p, rfl, hp, isName_check P.one_mem_P u⟩
      have hτ₁sub : ∀ G', ∀ _hG' : IsGeneric P G', val G' τ₁ ⊆ U := fun G' _ w hw ↦ by
        obtain ⟨c', p, hcp, _, rfl⟩ := Forcing.mem_val.mp hw
        obtain ⟨_, u, hu, _, _, he, _⟩ := ZFSet.mem_sep.mp hcp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [val_check (by exact ‹IsGeneric P G'›.one_mem)]; exact hu
      obtain ⟨σ, hσm, hσsub, hσn, hσaf, hσeq⟩ :=
        exists_nice_antichain_name hUm hτ₁m hτ₁n hτ₁sub
      have hσH : σ ∈ H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hσm
        (prod_mem_heredCardLtIn hθM hθReg hωθ
          (dom_mem_heredCardLtIn_h hθM hθReg.1 (check_mem_heredCardLtIn hθM hθReg hωθ h1H hUH))
          hPH) hσsub
      have hval_τ₁ : val G τ₁ = Y := ZFSet.ext fun w ↦ by
        constructor
        · intro hw
          obtain ⟨c', p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hw
          obtain ⟨_, u, hu, _, _, he, hf⟩ := ZFSet.mem_sep.mp hcp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [← hτ₀e]
          exact (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hUm hu))
            hτ₀m (isName_check P.one_mem_P u) hτ₀n).mpr ⟨p, hpG, hf⟩
        · intro hw
          have hwU : w ∈ U := hYU hw
          have hwm : val G (check P.one w) ∈ val G τ₀ := by
            rw [val_check hG.one_mem]; exact hτ₀e.symm ▸ hw
          obtain ⟨p, hpG, hf⟩ := (truth_mem hG
            (check_mem P.one_mem (TransitiveModel.trans hUm hwU))
            hτ₀m (isName_check P.one_mem_P w) hτ₀n).mp hwm
          exact Forcing.mem_val.mpr ⟨check P.one w, p, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr
              ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨w, hwU, rfl⟩⟩, hG.subset hpG⟩,
             w, hwU, p, hG.subset hpG, rfl, hf⟩, hpG, val_check hG.one_mem w⟩
      exact ⟨σ, hσH, hσn, hσsub, hσaf, (hσeq G hG).trans hval_τ₁⟩
    have hαH : α ∈ H := hH _ hαH_1 hα1
    have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
    have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ hωH
    have hcbH := hEl.1 hcbN
    have hTU_m : tuples M.carrier X (zfNat l) ∈ M.carrier :=
      tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
    have hTU_H : tuples M.carrier X (zfNat l) ∈ H :=
      tuples_mem_H_n0 hθM hθReg hωθ hXH l
    have hTU_eq : tuples W X (zfNat l) = tuples M.carrier X (zfNat l) :=
      (tuples_eq hXW (zfNat_mem_omega l)).trans (tuples_eq hXm (zfNat_mem_omega l)).symm
    have hCm_W : C ∈ W := hCm
    obtain ⟨σ_C, hσCH, hσCn, hσCs, hσCaf, hσCe⟩ := hpull hcbH hCm_W hbed.1
    obtain ⟨σ_D, hσDH, hσDn, hσDs, hσDaf, hσDe⟩ := hpull hfsH hDm hbed.2.1
    obtain ⟨σ_rk, hσrkH, hσrkn, hσrks, hσrkaf, hσrke⟩ :=
      hpull (prod_mem_heredCardLtIn hθM hθReg hωθ hfsH hαH) hrkm
        (fun z hz ↦ by
          obtain ⟨s, hs, γ, hγ, he⟩ := ZFSet.mem_prod.mp (hbed.2.2.2.2.1.1 hz)
          exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hbed.2.1 hs, hγ⟩)
    obtain ⟨σ_E, hσEH, hσEn, hσEs, _, hσEe⟩ :=
      hpull (prod_mem_heredCardLtIn hθM hθReg hωθ hfsH hTU_H) hEm
        (fun z hz ↦ by
          obtain ⟨s, hs, u, hu, he⟩ := ZFSet.mem_prod.mp (hbed.2.2.2.2.2.1 hz)
          exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hbed.2.1 hs, hTU_eq ▸ hu⟩)
    let env : ℕ → ZFSet.{u} := fun
      | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
      | 5 => check P.one α | 6 => check P.one (zfNat l)
      | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
      | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
      | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
      | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
      | _ => check P.one (tuples M.carrier X (zfNat l))
    have henvM : ∀ i, env i ∈ M.carrier := fun i ↦ by
      have hck : ∀ x ∈ M.carrier, check P.one x ∈ M.carrier := fun x hx ↦ check_mem P.one_mem hx
      match i with
      | 0 => exact ((mem_heredCardLtIn hθM hθReg.1).mp hσCH).1
      | 1 => exact ((mem_heredCardLtIn hθM hθReg.1).mp hσDH).1
      | 2 => exact ((mem_heredCardLtIn hθM hθReg.1).mp hσrkH).1
      | 3 => exact ((mem_heredCardLtIn hθM hθReg.1).mp hσEH).1
      | 4 => exact hτm
      | 5 => exact hck _ (TransitiveModel.trans aleph1In_mem hα1)
      | 6 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      | 7 => exact hck _ (codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
      | 8 => exact hck _ (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
      | 9 => exact hck _ (finSeqs_mem_of_mem omega_mem)
      | 10 => exact hck _ omega_mem
      | 11 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      | 12 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      | 13 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      | 14 => exact hck _ ((mem_heredCardLtIn hθM hθReg.1).mp hsnocH).1
      | _ + 15 => exact hck _ hTU_m
    have henvN : ∀ i, IsName P.P (env i) := fun i ↦ by
      match i with
      | 0 => exact hσCn | 1 => exact hσDn | 2 => exact hσrkn | 3 => exact hσEn | 4 => exact hτ_is
      | 5 => exact isName_check P.one_mem_P _ | 6 => exact isName_check P.one_mem_P _
      | 7 => exact isName_check P.one_mem_P _ | 8 => exact isName_check P.one_mem_P _
      | 9 => exact isName_check P.one_mem_P _ | 10 => exact isName_check P.one_mem_P _
      | 11 => exact isName_check P.one_mem_P _ | 12 => exact isName_check P.one_mem_P _
      | 13 => exact isName_check P.one_mem_P _ | 14 => exact isName_check P.one_mem_P _
      | _ + 15 => exact isName_check P.one_mem_P _
    have hreal_ev : D0F.eval d0f_borelEval (val G ∘ env) := by
      have hv : val G ∘ env = fun
          | 0 => C | 1 => D | 2 => rk | 3 => E | 4 => val G τ
          | 5 => α | 6 => zfNat l | 7 => codeLabel (zfNat l)
          | 8 => codeBase (zfNat l) | 9 => finSeqs ZFSet.omega.{u}
          | 10 => ZFSet.omega.{u} | 11 => zfNat 0 | 12 => zfNat 1 | 13 => zfNat 2
          | 14 => snocGraph.{u} | _ => tuples W X (zfNat l) := funext fun i ↦ by
        match i with
        | 0 => exact hσCe | 1 => exact hσDe | 2 => exact hσrke | 3 => exact hσEe | 4 => rfl
        | 5 => exact val_check hG.one_mem _ | 6 => exact val_check hG.one_mem _
        | 7 => exact val_check hG.one_mem _ | 8 => exact val_check hG.one_mem _
        | 9 => exact val_check hG.one_mem _ | 10 => exact val_check hG.one_mem _
        | 11 => exact val_check hG.one_mem _ | 12 => exact val_check hG.one_mem _
        | 13 => exact val_check hG.one_mem _ | 14 => exact val_check hG.one_mem _
        | _ + 15 => exact (val_check hG.one_mem _).trans hTU_eq.symm
      rw [hv]
      exact (eval_d0f_borelEval hXW (fun _ hs _ hk _ ↦ mem_snocGraph hs hk)
        (fun u hu i hi ↦ (mem_cantorRealsIn.mp
          (hXsubW (apply_mem_codomain ((mem_tuples hXW (zfNat_mem_omega l)).mp hu) hi))).2 |>
          fun h ↦ ⟨fun z hz ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
              exact ZFSet.pair_mem_prod.mpr
                ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩,
            h.2⟩)).mpr hbed
    obtain ⟨r₀, hr₀G, hr₀f⟩ := (D0F.truth_lemma hG d0f_borelEval henvM henvN).mp hreal_ev
    obtain ⟨r, hrG, hrr₀, hrq⟩ := hG.directed hr₀G hqG
    exact ⟨r, hG.subset hrG, hrq, α, hα1, hαo,
      σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
      hσCn, hσDn, hσrkn, hσEn, hσCs, hσDs, hσrks, hσEs,
      hσCaf, hσDaf, hσrkaf, hr₀f.mono hrr₀⟩
  -- Reflect the dense set `D_good` and a maximal antichain `A ⊆ D_good` into `N`.
  let GoodR : ZFSet.{u} → Prop := fun r ↦ r ∈ P.P ∧
    ∃ α ∈ aleph1In M.carrier, α.IsOrdinal ∧
    ∃ σ_C ∈ H, ∃ σ_D ∈ H, ∃ σ_rk ∈ H, ∃ σ_E ∈ H,
      IsName P.P σ_C ∧ IsName P.P σ_D ∧ IsName P.P σ_rk ∧ IsName P.P σ_E ∧
      σ_C ⊆ ZFSet.prod (dom (check P.one (codeBase (zfNat l)))) P.P ∧
      σ_D ⊆ ZFSet.prod (dom (check P.one (finSeqs ZFSet.omega.{u}))) P.P ∧
      σ_rk ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α))) P.P ∧
      σ_E ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u})
        (tuples M.carrier X (zfNat l))))) P.P ∧
      HasAntichainFibers P (codeBase (zfNat l)) σ_C ∧
      HasAntichainFibers P (finSeqs ZFSet.omega.{u}) σ_D ∧
      HasAntichainFibers P (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) σ_rk ∧
      d0f_borelEval.Forces P r (fun
        | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
        | 5 => check P.one α | 6 => check P.one (zfNat l)
        | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
        | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
        | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
        | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l)))
  -- All parameters of `GoodR` are in `N`; build `HThetaFormula` for `GoodR`.
  have hclN : codeLabel.{u} (zfNat l) ∈ N := by
    have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
    have hclH : codeLabel.{u} (zfNat l) ∈ H := by
      have hpm := prod_mem_heredCardLtIn hθM hθReg hωθ hωH
        (prod_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega l))
          (prod_mem_heredCardLtIn hθM hθReg hωθ hωH hωH))
      have hd : Definable1 M.carrier fun y ↦
          ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by
        have _ : zfNat.{u} l ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
        have _ : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
        have _ : ZFSet.omega.{u} ∈ M.carrier := omega_mem
        zfdef
      have hclm : codeLabel.{u} (zfNat l) ∈ M.carrier :=
        union_mem (insert_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
          (singleton_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))))
          (sep_mem_of_definable hd (prod_mem omega_mem
            (prod_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
              (prod_mem omega_mem omega_mem))))
      exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hclm
        (union_mem_heredCardLtIn hθM hθReg hωθ
          (insert_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega 0))
            (singleton_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega 1))))
          hpm) (fun y hy ↦ by
            rcases ZFSet.mem_union.mp hy with h | h
            · exact ZFSet.mem_union.mpr (.inl h)
            · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mp h).1))
    have h0N' := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
      (zfNat_mem_omega 0)
    have h1N' := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
      (zfNat_mem_omega 1)
    have h2N' := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
      (zfNat_mem_omega 2)
    have hlN' := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
      (zfNat_mem_omega l)
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        (∀ y ∈ ρ 0, y = ρ 1 ∨ y = ρ 2 ∨
          ∃ i ∈ ρ 4, ∃ j ∈ ρ 5, ∃ b ∈ ρ 5,
            y = ZFSet.pair (ρ 3) (ZFSet.pair i (ZFSet.pair j b))) ∧
        ρ 1 ∈ ρ 0 ∧ ρ 2 ∈ ρ 0 ∧
        ∀ i ∈ ρ 4, ∀ j ∈ ρ 5, ∀ b ∈ ρ 5,
          ZFSet.pair (ρ 3) (ZFSet.pair i (ZFSet.pair j b)) ∈ ρ 0 := by
      htheta_auto
    exact (elem_witness_of_HTheta hθM hθReg hωθ hEl hR
      (l := [zfNat 0, zfNat 1, zfNat 2, zfNat l, ZFSet.omega.{u}])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption) ⟨∅, h0N⟩
      ⟨codeLabel (zfNat l), hclH, fun y hy ↦ by
          rcases ZFSet.mem_union.mp hy with h | h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h1
            · exact .inl rfl
            · exact .inr (.inl (ZFSet.mem_singleton.mp h1))
          · obtain ⟨_, i, hi, j, hj, b, hb, he⟩ := ZFSet.mem_sep.mp h
            exact .inr (.inr ⟨i, hi, j, hj, b, hb, he⟩),
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inl rfl))),
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))),
        fun i hi j hj b hb ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           i, hi, j, hj, b, hb, rfl⟩))⟩).elim fun w ⟨hwN, ha, h0, h1, h2⟩ ↦ by
      have he : w = codeLabel (zfNat l) := ZFSet.ext fun y ↦ ⟨fun hy ↦ by
          rcases ha y hy with rfl | rfl | ⟨i, hi, j, hj, b, hb, rfl⟩
          · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inl rfl)))
          · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inr
              (ZFSet.mem_singleton.mpr rfl))))
          · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
               i, hi, j, hj, b, hb, rfl⟩)),
        fun hy ↦ by
          rcases ZFSet.mem_union.mp hy with h | h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h1'
            · exact h0
            · exact (ZFSet.mem_singleton.mp h1') ▸ h1
          · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h
            exact h2 i hi j hj b hb⟩
      exact he ▸ hwN
  have h0N' : zfNat.{u} 0 ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN
    isCountableIn_omega (zfNat_mem_omega 0)
  have h1N' : zfNat.{u} 1 ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN
    isCountableIn_omega (zfNat_mem_omega 1)
  have h2N' : zfNat.{u} 2 ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN
    isCountableIn_omega (zfNat_mem_omega 2)
  have hlN' : zfNat.{u} l ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN
    isCountableIn_omega (zfNat_mem_omega l)
  have hT_N : tuples M.carrier X (zfNat l) ∈ N := by
    have hTH := tuples_mem_H_n0 hθM hθReg hωθ hXH l
    have hR : HThetaFormula M.carrier θ fun ρ ↦
        (∀ u ∈ ρ 0, (∀ z ∈ u, ∃ i ∈ ρ 2, ∃ y ∈ ρ 1, z = ZFSet.pair i y) ∧
          (∀ i ∈ ρ 2, ∃ y ∈ ρ 1, ZFSet.pair i y ∈ u ∧
            ∀ y' ∈ ρ 1, ZFSet.pair i y' ∈ u → y' = y)) ∧
        ∀ u ∈ H, ((∀ z ∈ u, ∃ i ∈ ρ 2, ∃ y ∈ ρ 1, z = ZFSet.pair i y) ∧
          (∀ i ∈ ρ 2, ∃ y ∈ ρ 1, ZFSet.pair i y ∈ u ∧
            ∀ y' ∈ ρ 1, ZFSet.pair i y' ∈ u → y' = y)) → u ∈ ρ 0 := by
      htheta_auto
    exact (elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [X, zfNat l])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption) ⟨∅, h0N⟩
      ⟨tuples M.carrier X (zfNat l), hTH,
        fun u hu ↦ by
          have hf := (mem_tuples hXm (zfNat_mem_omega l)).mp hu
          exact ⟨fun z hz ↦ by
              obtain ⟨i, hi, y, hy, he⟩ := ZFSet.mem_prod.mp (hf.1 hz); exact ⟨i, hi, y, hy, he⟩,
            fun i hi ↦ let ⟨y, hm, hu'⟩ := hf.2 i hi
              ⟨y, (ZFSet.pair_mem_prod.mp (hf.1 hm)).2, hm, fun y' _ hy' ↦ hu' y' hy'⟩⟩,
        fun u _ ⟨hs, ht⟩ ↦ (mem_tuples hXm (zfNat_mem_omega l)).mpr
          ⟨fun z hz ↦ let ⟨i, hi, y, hy, he⟩ := hs z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
           fun i hi ↦ let ⟨y, _, hm, hu'⟩ := ht i hi
             ⟨y, hm, fun y' hy' ↦ hu' y' (let ⟨_, _, y'', hy'', he⟩ := hs _ hy'
               (ZFSet.pair_inj.mp he).2 ▸ hy'') hy'⟩⟩⟩).elim fun w ⟨hwN, ha, hb⟩ ↦ by
      have he : w = tuples M.carrier X (zfNat l) := ZFSet.ext fun u ↦ ⟨fun hu ↦
          (mem_tuples hXm (zfNat_mem_omega l)).mpr
            (let ⟨hs, ht⟩ := ha u hu
             ⟨fun z hz ↦ let ⟨i, hi, y, hy, he'⟩ := hs z hz; he' ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
              fun i hi ↦ let ⟨y, _, hm, hu'⟩ := ht i hi
                ⟨y, hm, fun y' hy' ↦ hu' y' (let ⟨_, _, y'', hy'', he'⟩ := hs _ hy'
                  (ZFSet.pair_inj.mp he').2 ▸ hy'') hy'⟩⟩),
        fun hu ↦ hb u (hH _ hTH hu) (by
          have hf := (mem_tuples hXm (zfNat_mem_omega l)).mp hu
          exact ⟨fun z hz ↦ by
              obtain ⟨i, hi, y, hy, he⟩ := ZFSet.mem_prod.mp (hf.1 hz); exact ⟨i, hi, y, hy, he⟩,
            fun i hi ↦ let ⟨y, hm, hu'⟩ := hf.2 i hi
              ⟨y, (ZFSet.pair_mem_prod.mp (hf.1 hm)).2, hm, fun y' _ hy' ↦ hu' y' hy'⟩⟩)⟩
      exact he ▸ hwN
  -- Build `φ_B` directly as a `ZFFormula` so `φ_wit := .ex^5 φ_B` peels directly into `N`.
  obtain ⟨φ_B, hφ_B⟩ : HThetaFormula M.carrier θ fun ρ ↦
      -- `ρ`: `0=σ_E, 1=σ_rk, 2=σ_D, 3=σ_C, 4=α, 5=r, 6=P, 7=le, 8=one, 9=τ, 10=l,`
      -- `11=cl, 12=cb, 13=fs, 14=ω, 15=0, 16=1, 17=2, 18=snoc, 19=tup`.
      (ρ 4).IsOrdinal ∧ HasInjectionIn M.carrier (ρ 4) (ρ 14) ∧
      ρ 3 ⊆ ZFSet.prod (dom (check (ρ 8) (ρ 12))) (ρ 6) ∧
      ρ 2 ⊆ ZFSet.prod (dom (check (ρ 8) (ρ 13))) (ρ 6) ∧
      (∀ z ∈ ρ 1, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∃ p ∈ ρ 6,
        z = ZFSet.pair (check (ρ 8) u) p) ∧
      (∀ z ∈ ρ 0, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 19), ∃ p ∈ ρ 6,
        z = ZFSet.pair (check (ρ 8) u) p) ∧
      (∀ u ∈ ρ 12, ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
        ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 3 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 3 →
        w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
      (∀ u ∈ ρ 13, ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
        ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 2 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 2 →
        w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
      (∀ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
        ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 1 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 1 →
        w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
      ∃ cα ∈ H, cα = check (ρ 8) (ρ 4) ∧
      ∃ cl ∈ H, cl = check (ρ 8) (ρ 10) ∧
      ∃ ccl ∈ H, ccl = check (ρ 8) (ρ 11) ∧
      ∃ ccb ∈ H, ccb = check (ρ 8) (ρ 12) ∧
      ∃ cfs ∈ H, cfs = check (ρ 8) (ρ 13) ∧
      ∃ cω ∈ H, cω = check (ρ 8) (ρ 14) ∧
      ∃ c0 ∈ H, c0 = check (ρ 8) (ρ 15) ∧
      ∃ c1 ∈ H, c1 = check (ρ 8) (ρ 16) ∧
      ∃ c2 ∈ H, c2 = check (ρ 8) (ρ 17) ∧
      ∃ csn ∈ H, csn = check (ρ 8) (ρ 18) ∧
      ∃ ctu ∈ H, ctu = check (ρ 8) (ρ 19) ∧
      Realize { z | z ∈ H } φ_f (fun
        | 0 => ρ 6 | 1 => ρ 7 | 2 => ρ 5
        | 3 => ρ 3 | 4 => ρ 2 | 5 => ρ 1 | 6 => ρ 0 | 7 => ρ 9
        | 8 => cα | 9 => cl | 10 => ccl | 11 => ccb | 12 => cfs | 13 => cω
        | 14 => c0 | 15 => c1 | 16 => c2 | 17 => csn | _ => ctu) := by
    obtain ⟨φc, hφc⟩ := exists_formula_check_H (M := M.carrier)
    -- `HThetaFormula` helper for `check (ρ i1) (ρ iu) = ρ ic`.
    have hck_f : ∀ (i1 iu ic : ℕ), HThetaFormula M.carrier θ fun ρ ↦
        check (ρ i1) (ρ iu) = ρ ic := fun i1 iu ic ↦
      ⟨φc.reindex fun | 0 => i1 | 1 => iu | _ => ic, fun ρ hρ ↦ by
        rw [realize_reindex]
        exact (hφc hθM hθReg hωθ (hρ i1) (hρ iu) (hρ ic)
          (ρ ∘ fun | 0 => i1 | 1 => iu | _ => ic) rfl rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ <;> exact hρ _)).trans eq_comm⟩
    -- `HThetaFormula` helper for `ρ iσ ⊆ dom (check (ρ i1) (ρ iU)) × ρ iP`.
    have hsub_f : ∀ (iσ iU iP i1 : ℕ), HThetaFormula M.carrier θ fun ρ ↦
        ρ iσ ⊆ ZFSet.prod (dom (check (ρ i1) (ρ iU))) (ρ iP) := fun iσ iU iP i1 ↦
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iσ + 1))).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iU + 2))).and
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iP + 3))).and
            (HThetaFormula.ex ((hck_f (i1 + 4) 2 0).and
              (HThetaFormula.eq (.var 3)
                (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 1))))))))))).of_iff
        fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          constructor
          · intro h z hz
            obtain ⟨u, _, hu, p, _, hp, cu, _, hcu, he⟩ := h z (hH _ (hρ iσ) hz) hz
            exact he ▸ ZFSet.pair_mem_prod.mpr
              ⟨mem_dom.mpr ⟨ρ i1, mem_check.mpr ⟨u, hu, hcu.symm ▸ rfl⟩⟩, hp⟩
          · intro h z _ hz
            obtain ⟨d, hd, p, hp, he⟩ := ZFSet.mem_prod.mp (h hz)
            obtain ⟨_, hx⟩ := mem_dom.mp hd
            obtain ⟨u, hu, hce⟩ := mem_check.mp hx
            have hcuH := check_mem_heredCardLtIn hθM hθReg hωθ (hρ i1) (hH _ (hρ iU) hu)
            exact ⟨u, hH _ (hρ iU) hu, hu, p, hH _ (hρ iP) hp, hp, check (ρ i1) u, hcuH, rfl,
              (ZFSet.pair_inj.mp hce).1 ▸ he⟩
    -- `HThetaFormula` helper for antichain fibers over `ρ iU`.
    have haf_f : ∀ (iσ iU iP iL i1 : ℕ), HThetaFormula M.carrier θ fun ρ ↦
        ∀ u ∈ ρ iU, ∀ w₁ ∈ ρ iP, ∀ w₂ ∈ ρ iP,
          ZFSet.pair (check (ρ i1) u) w₁ ∈ ρ iσ → ZFSet.pair (check (ρ i1) u) w₂ ∈ ρ iσ →
          w₁ ≠ w₂ → ¬ ∃ v ∈ ρ iP, ZFSet.pair v w₁ ∈ ρ iL ∧ ZFSet.pair v w₂ ∈ ρ iL :=
      fun iσ iU iP iL i1 ↦
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iU + 1))).imp
          (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iP + 2))).imp
            (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iP + 3))).imp
              (HThetaFormula.all ((hck_f (i1 + 4) 3 0).imp
                ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 2))
                    (.var (iσ + 4))).imp
                  ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 1))
                      (.var (iσ + 4))).imp
                    ((HThetaFormula.eq (.var 2) (.var 1)).not.imp
                      ((HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iP + 5))).and
                        ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 3))
                            (.var (iL + 5))).and
                          (HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 2))
                            (.var (iL + 5)))))).not)))))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            refine forall_congr' fun u ↦ ⟨fun h hu ↦ ?_, fun h _ hu ↦ ?_⟩
            · have huH := hH _ (hρ iU) hu
              have hcuH := check_mem_heredCardLtIn hθM hθReg hωθ (hρ i1) huH
              exact fun w₁ hw₁ w₂ hw₂ h1 h2 hne ⟨v, hv, hv1, hv2⟩ ↦
                h huH hu w₁ (hH _ (hρ iP) hw₁) hw₁ w₂ (hH _ (hρ iP) hw₂) hw₂
                  (check (ρ i1) u) hcuH rfl h1 h2 hne ⟨v, hH _ (hρ iP) hv, hv, hv1, hv2⟩
            · exact fun w₁ _ hw₁ w₂ _ hw₂ cu _ hcu h1 h2 hne ⟨v, _, hv, hv1, hv2⟩ ↦
                h hu w₁ hw₁ w₂ hw₂ (hcu.symm ▸ h1) (hcu.symm ▸ h2) hne ⟨v, hv, hv1, hv2⟩
    have hord_ht : HThetaFormula M.carrier θ fun ρ ↦ (ρ 0).IsOrdinal :=
      (show HThetaFormula M.carrier θ fun ρ ↦
          (∀ x ∈ ρ 0, ∀ y ∈ x, y ∈ ρ 0) ∧ ∀ x ∈ ρ 0, ∀ y ∈ x, ∀ z ∈ y, z ∈ x
        by htheta_auto).of_iff fun ρ _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm
    -- Assemble the `ZFFormula` for the body inside 5 existential quantifiers
    -- (`α, σ_C, σ_D, σ_rk, σ_E`, then 11 check-name quantifiers).
    have hraw : HThetaFormula M.carrier θ fun ρ ↦
        (ρ 4).IsOrdinal ∧ HasInjectionIn M.carrier (ρ 4) (ρ 14) ∧
        ρ 3 ⊆ ZFSet.prod (dom (check (ρ 8) (ρ 12))) (ρ 6) ∧
        ρ 2 ⊆ ZFSet.prod (dom (check (ρ 8) (ρ 13))) (ρ 6) ∧
        (∀ z ∈ ρ 1, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∃ p ∈ ρ 6,
          z = ZFSet.pair (check (ρ 8) u) p) ∧
        (∀ z ∈ ρ 0, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 19), ∃ p ∈ ρ 6,
          z = ZFSet.pair (check (ρ 8) u) p) ∧
        (∀ u ∈ ρ 12, ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
          ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 3 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 3 →
          w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
        (∀ u ∈ ρ 13, ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
          ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 2 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 2 →
          w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
        (∀ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
          ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 1 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 1 →
          w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7) ∧
        ∃ cα ∈ H, cα = check (ρ 8) (ρ 4) ∧
        ∃ cl ∈ H, cl = check (ρ 8) (ρ 10) ∧
        ∃ ccl ∈ H, ccl = check (ρ 8) (ρ 11) ∧
        ∃ ccb ∈ H, ccb = check (ρ 8) (ρ 12) ∧
        ∃ cfs ∈ H, cfs = check (ρ 8) (ρ 13) ∧
        ∃ cω ∈ H, cω = check (ρ 8) (ρ 14) ∧
        ∃ c0 ∈ H, c0 = check (ρ 8) (ρ 15) ∧
        ∃ c1 ∈ H, c1 = check (ρ 8) (ρ 16) ∧
        ∃ c2 ∈ H, c2 = check (ρ 8) (ρ 17) ∧
        ∃ csn ∈ H, csn = check (ρ 8) (ρ 18) ∧
        ∃ ctu ∈ H, ctu = check (ρ 8) (ρ 19) ∧
        Realize { z | z ∈ H } φ_f (fun
          | 0 => ρ 6 | 1 => ρ 7 | 2 => ρ 5
          | 3 => ρ 3 | 4 => ρ 2 | 5 => ρ 1 | 6 => ρ 0 | 7 => ρ 9
          | 8 => cα | 9 => cl | 10 => ccl | 11 => ccb | 12 => cfs | 13 => cω
          | 14 => c0 | 15 => c1 | 16 => c2 | 17 => csn | _ => ctu) := by
      have hsub_rk : HThetaFormula M.carrier θ fun ρ ↦
          ∀ z ∈ ρ 1, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∃ p ∈ ρ 6,
            z = ZFSet.pair (check (ρ 8) u) p :=
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 2)).imp
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0)
              (HThetaTerm.prod hθM hθReg hωθ (.var 15) (.var 6))).and
            (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 9)).and
              (HThetaFormula.ex ((hck_f 12 2 0).and
                (HThetaFormula.eq (.var 3)
                  (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 1))))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hρ 13) (hρ 4)
            refine forall_congr' fun z ↦ ⟨fun h hz ↦ ?_, fun h _ hz ↦ ?_⟩
            · obtain ⟨u, _, hu, p, _, hp, cu, _, hcu, he⟩ := h (hH _ (hρ 1) hz) hz
              exact ⟨u, hu, p, hp, by rw [hcu]; exact he⟩
            · obtain ⟨u, hu, p, hp, he⟩ := h hz
              exact ⟨u, hH _ hpH hu, hu, p, hH _ (hρ 6) hp, hp, check (ρ 8) u,
                check_mem_heredCardLtIn hθM hθReg hωθ (hρ 8) (hH _ hpH hu), rfl, he⟩
      have hsub_E : HThetaFormula M.carrier θ fun ρ ↦
          ∀ z ∈ ρ 0, ∃ u ∈ ZFSet.prod (ρ 13) (ρ 19), ∃ p ∈ ρ 6,
            z = ZFSet.pair (check (ρ 8) u) p :=
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 1)).imp
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0)
              (HThetaTerm.prod hθM hθReg hωθ (.var 15) (.var 21))).and
            (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 9)).and
              (HThetaFormula.ex ((hck_f 12 2 0).and
                (HThetaFormula.eq (.var 3)
                  (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 1))))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hρ 13) (hρ 19)
            refine forall_congr' fun z ↦ ⟨fun h hz ↦ ?_, fun h _ hz ↦ ?_⟩
            · obtain ⟨u, _, hu, p, _, hp, cu, _, hcu, he⟩ := h (hH _ (hρ 0) hz) hz
              exact ⟨u, hu, p, hp, by rw [hcu]; exact he⟩
            · obtain ⟨u, hu, p, hp, he⟩ := h hz
              exact ⟨u, hH _ hpH hu, hu, p, hH _ (hρ 6) hp, hp, check (ρ 8) u,
                check_mem_heredCardLtIn hθM hθReg hωθ (hρ 8) (hH _ hpH hu), rfl, he⟩
      have haf_rk : HThetaFormula M.carrier θ fun ρ ↦
          ∀ u ∈ ZFSet.prod (ρ 13) (ρ 4), ∀ w₁ ∈ ρ 6, ∀ w₂ ∈ ρ 6,
            ZFSet.pair (check (ρ 8) u) w₁ ∈ ρ 1 → ZFSet.pair (check (ρ 8) u) w₂ ∈ ρ 1 →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 6, ZFSet.pair v w₁ ∈ ρ 7 ∧ ZFSet.pair v w₂ ∈ ρ 7 :=
        (HThetaFormula.all ((HThetaFormula.mem (.var 0)
            (HThetaTerm.prod hθM hθReg hωθ (.var 14) (.var 5))).imp
          (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 8)).imp
            (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 9)).imp
              (HThetaFormula.all ((hck_f 12 3 0).imp
                ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 2))
                    (.var 5)).imp
                  ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 1))
                      (.var 5)).imp
                    ((HThetaFormula.eq (.var 2) (.var 1)).not.imp
                      ((HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 11)).and
                        ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 3))
                            (.var 12)).and
                          (HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (.var 0) (.var 2))
                            (.var 12)))))).not))))))))))).of_iff
          fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hρ 13) (hρ 4)
            refine forall_congr' fun u ↦ ⟨fun h hu ↦ ?_, fun h _ hu ↦ ?_⟩
            · have huH := hH _ hpH hu
              have hcuH := check_mem_heredCardLtIn hθM hθReg hωθ (hρ 8) huH
              exact fun w₁ hw₁ w₂ hw₂ h1 h2 hne ⟨v, hv, hv1, hv2⟩ ↦
                h huH hu w₁ (hH _ (hρ 6) hw₁) hw₁ w₂ (hH _ (hρ 6) hw₂) hw₂
                  (check (ρ 8) u) hcuH rfl h1 h2 hne ⟨v, hH _ (hρ 6) hv, hv, hv1, hv2⟩
            · exact fun w₁ _ hw₁ w₂ _ hw₂ cu _ hcu h1 h2 hne ⟨v, _, hv, hv1, hv2⟩ ↦
                h hu w₁ hw₁ w₂ hw₂ (hcu.symm ▸ h1) (hcu.symm ▸ h2) hne ⟨v, hv, hv1, hv2⟩
      -- 11 check-name quantifiers + `φ_f`.
      let sh_f : ℕ → ℕ := fun
        | 0 => 17 | 1 => 18 | 2 => 16
        | 3 => 14 | 4 => 13 | 5 => 12 | 6 => 11 | 7 => 20
        | 8 => 10 | 9 => 9 | 10 => 8 | 11 => 7 | 12 => 6 | 13 => 5
        | 14 => 4 | 15 => 3 | 16 => 2 | 17 => 1 | _ => 0
      have hcks : HThetaFormula M.carrier θ fun ρ ↦
          ∃ cα ∈ H, check (ρ 8) (ρ 4) = cα ∧
          ∃ cl ∈ H, check (ρ 8) (ρ 10) = cl ∧
          ∃ ccl ∈ H, check (ρ 8) (ρ 11) = ccl ∧
          ∃ ccb ∈ H, check (ρ 8) (ρ 12) = ccb ∧
          ∃ cfs ∈ H, check (ρ 8) (ρ 13) = cfs ∧
          ∃ cω ∈ H, check (ρ 8) (ρ 14) = cω ∧
          ∃ c0 ∈ H, check (ρ 8) (ρ 15) = c0 ∧
          ∃ c1 ∈ H, check (ρ 8) (ρ 16) = c1 ∧
          ∃ c2 ∈ H, check (ρ 8) (ρ 17) = c2 ∧
          ∃ csn ∈ H, check (ρ 8) (ρ 18) = csn ∧
          ∃ ctu ∈ H, check (ρ 8) (ρ 19) = ctu ∧
          Realize { z | z ∈ H } φ_f (fun
            | 0 => ρ 6 | 1 => ρ 7 | 2 => ρ 5
            | 3 => ρ 3 | 4 => ρ 2 | 5 => ρ 1 | 6 => ρ 0 | 7 => ρ 9
            | 8 => cα | 9 => cl | 10 => ccl | 11 => ccb | 12 => cfs | 13 => cω
            | 14 => c0 | 15 => c1 | 16 => c2 | 17 => csn | _ => ctu) :=
        (HThetaFormula.ex ((hck_f 9 5 0).and
          (HThetaFormula.ex ((hck_f 10 12 0).and
            (HThetaFormula.ex ((hck_f 11 14 0).and
              (HThetaFormula.ex ((hck_f 12 16 0).and
                (HThetaFormula.ex ((hck_f 13 18 0).and
                  (HThetaFormula.ex ((hck_f 14 20 0).and
                    (HThetaFormula.ex ((hck_f 15 22 0).and
                      (HThetaFormula.ex ((hck_f 16 24 0).and
                        (HThetaFormula.ex ((hck_f 17 26 0).and
                          (HThetaFormula.ex ((hck_f 18 28 0).and
                            (HThetaFormula.ex ((hck_f 19 30 0).and
                              ⟨φ_f.reindex sh_f, fun _ _ ↦ by
                                rw [realize_reindex]⟩)))))))))))))))))))))).of_iff
          fun ρ _ ↦ by
            simp only [envCons_zero, envCons_succ, Function.comp_def]
            refine exists_congr fun x ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x1 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x2 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x3 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x4 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x5 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x6 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x7 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x8 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x9 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun x10 ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
                have he : (fun i ↦
                    envCons x10 (envCons x9 (envCons x8 (envCons x7 (envCons x6
                      (envCons x5 (envCons x4 (envCons x3 (envCons x2 (envCons x1
                        (envCons x ρ)))))))))) (sh_f i)) =
                  (fun | 0 => ρ 6 | 1 => ρ 7 | 2 => ρ 5 | 3 => ρ 3 | 4 => ρ 2 | 5 => ρ 1
                       | 6 => ρ 0 | 7 => ρ 9 | 8 => x | 9 => x1 | 10 => x2 | 11 => x3
                       | 12 => x4 | 13 => x5 | 14 => x6 | 15 => x7 | 16 => x8
                       | 17 => x9 | _ => x10) := funext fun i ↦ by
                  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ |
                    _ | _ | _ | _ | _ | _ | _ | _ | _ <;>
                    simp [sh_f, envCons_zero, envCons_succ]
                exact (congrArg (Realize { z | z ∈ H } φ_f) he).to_iff
      exact ((hord_ht.reindex (fun | 0 => 4 | n => n)).and
        ((hcnt_f 4 14).and
          ((hsub_f 3 12 6 8).and
            ((hsub_f 2 13 6 8).and
              (hsub_rk.and (hsub_E.and
                ((haf_f 3 12 6 7 8).and
                  ((haf_f 2 13 6 7 8).and
                    (haf_rk.and hcks))))))))).of_iff fun ρ _ ↦ by
        simp only [Function.comp_def]
        constructor
        · rintro ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9,
            cα, hcα, rfl, cl, hcl, rfl, ccl, hccl, rfl, ccb, hccb, rfl,
            cfs, hcfs, rfl, cω, hcω, rfl, c0, hc0, rfl, c1, hc1, rfl,
            c2, hc2, rfl, csn, hcsn, rfl, ctu, hctu, rfl, hrf⟩
          exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9,
            _, hcα, rfl, _, hcl, rfl, _, hccl, rfl, _, hccb, rfl,
            _, hcfs, rfl, _, hcω, rfl, _, hc0, rfl, _, hc1, rfl,
            _, hc2, rfl, _, hcsn, rfl, _, hctu, rfl, hrf⟩
        · rintro ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9,
            cα, hcα, rfl, cl, hcl, rfl, ccl, hccl, rfl, ccb, hccb, rfl,
            cfs, hcfs, rfl, cω, hcω, rfl, c0, hc0, rfl, c1, hc1, rfl,
            c2, hc2, rfl, csn, hcsn, rfl, ctu, hctu, rfl, hrf⟩
          exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9,
            _, hcα, rfl, _, hcl, rfl, _, hccl, rfl, _, hccb, rfl,
            _, hcfs, rfl, _, hcω, rfl, _, hc0, rfl, _, hc1, rfl,
            _, hc2, rfl, _, hcsn, rfl, _, hctu, rfl, hrf⟩
    exact hraw
  let φ_wit : ZFFormula := .ex (.ex (.ex (.ex (.ex φ_B))))
  have hφ_wit : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ H) →
      (Realize { z | z ∈ H } φ_wit ρ ↔
        ∃ α ∈ H, α.IsOrdinal ∧ HasInjectionIn M.carrier α (ρ 9) ∧
        ∃ σ_C ∈ H, ∃ σ_D ∈ H, ∃ σ_rk ∈ H, ∃ σ_E ∈ H,
          σ_C ⊆ ZFSet.prod (dom (check (ρ 3) (ρ 7))) (ρ 1) ∧
          σ_D ⊆ ZFSet.prod (dom (check (ρ 3) (ρ 8))) (ρ 1) ∧
          σ_rk ⊆ ZFSet.prod (dom (check (ρ 3) (ZFSet.prod (ρ 8) α))) (ρ 1) ∧
          σ_E ⊆ ZFSet.prod (dom (check (ρ 3) (ZFSet.prod (ρ 8) (ρ 14)))) (ρ 1) ∧
          (∀ u ∈ ρ 7, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_C → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_C →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          (∀ u ∈ ρ 8, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_D → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_D →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          (∀ u ∈ ZFSet.prod (ρ 8) α, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_rk → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_rk →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          ∃ cα ∈ H, cα = check (ρ 3) α ∧
          ∃ cl ∈ H, cl = check (ρ 3) (ρ 5) ∧
          ∃ ccl ∈ H, ccl = check (ρ 3) (ρ 6) ∧
          ∃ ccb ∈ H, ccb = check (ρ 3) (ρ 7) ∧
          ∃ cfs ∈ H, cfs = check (ρ 3) (ρ 8) ∧
          ∃ cω ∈ H, cω = check (ρ 3) (ρ 9) ∧
          ∃ c0 ∈ H, c0 = check (ρ 3) (ρ 10) ∧
          ∃ c1 ∈ H, c1 = check (ρ 3) (ρ 11) ∧
          ∃ c2 ∈ H, c2 = check (ρ 3) (ρ 12) ∧
          ∃ csn ∈ H, csn = check (ρ 3) (ρ 13) ∧
          ∃ ctu ∈ H, ctu = check (ρ 3) (ρ 14) ∧
          Realize { z | z ∈ H } φ_f (fun
            | 0 => ρ 1 | 1 => ρ 2 | 2 => ρ 0
            | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => ρ 4
            | 8 => cα | 9 => cl | 10 => ccl | 11 => ccb | 12 => cfs | 13 => cω
            | 14 => c0 | 15 => c1 | 16 => c2 | 17 => csn | _ => ctu)) := fun ρ hρ ↦ by
    simp only [φ_wit, realize_ex, Set.mem_ofPred_eq]
    refine exists_congr fun α ↦ and_congr_right fun hαH ↦
      ⟨fun ⟨σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH, hr⟩ ↦ by
          have hb := (hφ_B (envCons σ_E (envCons σ_rk (envCons σ_D (envCons σ_C
            (envCons α ρ))))) (fun i ↦ by
              rcases i with _ | _ | _ | _ | _ | i
              · exact hσEH
              · exact hσrkH
              · exact hσDH
              · exact hσCH
              · exact hαH
              · exact hρ i)).mp hr
          simp only [envCons_zero, envCons_succ] at hb
          refine ⟨hb.1, hb.2.1, σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
            hb.2.2.1, hb.2.2.2.1, ?_, ?_, hb.2.2.2.2.2.2.1, hb.2.2.2.2.2.2.2.1,
            hb.2.2.2.2.2.2.2.2.1, hb.2.2.2.2.2.2.2.2.2⟩
          · intro z hz
            obtain ⟨u, hu, p, hp, he⟩ := hb.2.2.2.2.1 z hz
            exact he ▸ ZFSet.pair_mem_prod.mpr
              ⟨mem_dom.mpr ⟨ρ 3, mem_check.mpr ⟨u, hu, rfl⟩⟩, hp⟩
          · intro z hz
            obtain ⟨u, hu, p, hp, he⟩ := hb.2.2.2.2.2.1 z hz
            exact he ▸ ZFSet.pair_mem_prod.mpr
              ⟨mem_dom.mpr ⟨ρ 3, mem_check.mpr ⟨u, hu, rfl⟩⟩, hp⟩,
       fun ⟨ho, hc, σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
           hsC, hsD, hsrk, hsE, haC, haD, hark, hcks⟩ ↦
         ⟨σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
           (hφ_B (envCons σ_E (envCons σ_rk (envCons σ_D (envCons σ_C
             (envCons α ρ))))) (fun i ↦ by
               rcases i with _ | _ | _ | _ | _ | i
               · exact hσEH
               · exact hσrkH
               · exact hσDH
               · exact hσCH
               · exact hαH
               · exact hρ i)).mpr
             ⟨ho, hc, hsC, hsD,
               fun z hz ↦ let ⟨d, hd, p, hp, he⟩ := ZFSet.mem_prod.mp (hsrk hz)
                 let ⟨_, hx⟩ := mem_dom.mp hd; let ⟨u, hu, hce⟩ := mem_check.mp hx
                 ⟨u, hu, p, hp, (ZFSet.pair_inj.mp hce).1 ▸ he⟩,
               fun z hz ↦ let ⟨d, hd, p, hp, he⟩ := ZFSet.mem_prod.mp (hsE hz)
                 let ⟨_, hx⟩ := mem_dom.mp hd; let ⟨u, hu, hce⟩ := mem_check.mp hx
                 ⟨u, hu, p, hp, (ZFSet.pair_inj.mp hce).1 ▸ he⟩,
               haC, haD, hark, hcks⟩⟩⟩
  -- Unpack the 5 existentials of `φ_wit` to reflect `(α, σ_C, σ_D, σ_rk, σ_E)` into `N`.
  let φG : ZFFormula := .and (.mem 0 1) φ_wit
  have hφG_raw : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ H) →
      (Realize { z | z ∈ H } φG ρ ↔ ρ 0 ∈ ρ 1 ∧
        ∃ α ∈ H, α.IsOrdinal ∧ HasInjectionIn M.carrier α (ρ 9) ∧
        ∃ σ_C ∈ H, ∃ σ_D ∈ H, ∃ σ_rk ∈ H, ∃ σ_E ∈ H,
          σ_C ⊆ ZFSet.prod (dom (check (ρ 3) (ρ 7))) (ρ 1) ∧
          σ_D ⊆ ZFSet.prod (dom (check (ρ 3) (ρ 8))) (ρ 1) ∧
          σ_rk ⊆ ZFSet.prod (dom (check (ρ 3) (ZFSet.prod (ρ 8) α))) (ρ 1) ∧
          σ_E ⊆ ZFSet.prod (dom (check (ρ 3) (ZFSet.prod (ρ 8) (ρ 14)))) (ρ 1) ∧
          (∀ u ∈ ρ 7, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_C → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_C →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          (∀ u ∈ ρ 8, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_D → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_D →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          (∀ u ∈ ZFSet.prod (ρ 8) α, ∀ w₁ ∈ ρ 1, ∀ w₂ ∈ ρ 1,
            ZFSet.pair (check (ρ 3) u) w₁ ∈ σ_rk → ZFSet.pair (check (ρ 3) u) w₂ ∈ σ_rk →
            w₁ ≠ w₂ → ¬ ∃ v ∈ ρ 1, ZFSet.pair v w₁ ∈ ρ 2 ∧ ZFSet.pair v w₂ ∈ ρ 2) ∧
          ∃ cα ∈ H, cα = check (ρ 3) α ∧
          ∃ cl ∈ H, cl = check (ρ 3) (ρ 5) ∧
          ∃ ccl ∈ H, ccl = check (ρ 3) (ρ 6) ∧
          ∃ ccb ∈ H, ccb = check (ρ 3) (ρ 7) ∧
          ∃ cfs ∈ H, cfs = check (ρ 3) (ρ 8) ∧
          ∃ cω ∈ H, cω = check (ρ 3) (ρ 9) ∧
          ∃ c0 ∈ H, c0 = check (ρ 3) (ρ 10) ∧
          ∃ c1 ∈ H, c1 = check (ρ 3) (ρ 11) ∧
          ∃ c2 ∈ H, c2 = check (ρ 3) (ρ 12) ∧
          ∃ csn ∈ H, csn = check (ρ 3) (ρ 13) ∧
          ∃ ctu ∈ H, ctu = check (ρ 3) (ρ 14) ∧
          Realize { z | z ∈ H } φ_f (fun
            | 0 => ρ 1 | 1 => ρ 2 | 2 => ρ 0
            | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => ρ 4
            | 8 => cα | 9 => cl | 10 => ccl | 11 => ccb | 12 => cfs | 13 => cω
            | 14 => c0 | 15 => c1 | 16 => c2 | 17 => csn | _ => ctu)) := fun ρ hρ ↦ by
    simp only [φG, realize_and, realize_mem, hφ_wit ρ hρ]
  let params : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => P.one | 3 => τ | 4 => zfNat l
    | 5 => codeLabel (zfNat l) | 6 => codeBase (zfNat l)
    | 7 => finSeqs ZFSet.omega.{u} | 8 => ZFSet.omega.{u}
    | 9 => zfNat 0 | 10 => zfNat 1 | 11 => zfNat 2
    | 12 => snocGraph.{u} | _ => tuples M.carrier X (zfNat l)
  have hparamsN : ∀ i, params i ∈ N := fun i ↦ by
    match i with
    | 0 => exact hPN | 1 => exact hLN | 2 => exact h1N | 3 => exact hτN | 4 => exact hlN'
    | 5 => exact hclN | 6 => exact hcbN | 7 => exact hfsN | 8 => exact hωN
    | 9 => exact h0N' | 10 => exact h1N' | 11 => exact h2N' | 12 => exact hsnocN
    | _ + 13 => exact hT_N
  have hparamsH : ∀ i, params i ∈ H := fun i ↦ hEl.1 (hparamsN i)
  have hφG_iff : ∀ r ∈ H, Realize { z | z ∈ H } φG (envCons r params) ↔ GoodR r := fun r hrH ↦ by
    rw [hφG_raw (envCons r params) (fun i ↦ by cases i <;> [exact hrH; exact hparamsH _])]
    simp only [envCons_zero, envCons_succ, params]
    have hisName_of_sub : ∀ {U σ : ZFSet.{u}},
        σ ⊆ ZFSet.prod (dom (check P.one U)) P.P → IsName P.P σ := fun hsub ↦
      isName_iff.mpr fun z hz ↦ by
        obtain ⟨d, hd, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
        obtain ⟨_, hx⟩ := mem_dom.mp hd
        obtain ⟨u, _, hce⟩ := mem_check.mp hx
        exact ⟨d, p, rfl, hp, (ZFSet.pair_inj.mp hce).1 ▸ isName_check P.one_mem_P u⟩
    have hck_memH : ∀ x ∈ M.carrier, x ∈ H → check P.one x ∈ H := fun _ _ hxH ↦
      check_mem_heredCardLtIn hθM hθReg hωθ h1H hxH
    have hα_iff : ∀ α ∈ H, α.IsOrdinal → (IsCountableIn M.carrier α ↔ α ∈ aleph1In M.carrier) :=
      fun α hαH ho ↦ ⟨fun hc ↦ mem_aleph1In_of_isCountableIn
        ((mem_heredCardLtIn hθM hθReg.1).mp hαH).1 ho hc, isCountableIn_of_mem_aleph1In⟩
    refine and_congr_right fun _ ↦ exists_congr fun α ↦ ?_
    constructor
    · rintro ⟨hαH, hαo, hαc, σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
        hsC, hsD, hsrk, hsE, haC, haD, hark,
        cα, hcαH, rfl, cl, hclH, rfl, ccl, hcclH, rfl, ccb, hccbH, rfl,
        cfs, hcfsH, rfl, cω, hcωH, rfl, c0, hc0H, rfl, c1, hc1H, rfl,
        c2, hc2H, rfl, csn, hcsnH, rfl, ctu, hctuH, rfl, hrf⟩
      have hα1 := (hα_iff α hαH hαo).mp hαc
      let fenv : ℕ → ZFSet.{u} := fun
        | 0 => P.P | 1 => P.le | 2 => r
        | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => τ
        | 8 => check P.one α | 9 => check P.one (zfNat l)
        | 10 => check P.one (codeLabel (zfNat l)) | 11 => check P.one (codeBase (zfNat l))
        | 12 => check P.one (finSeqs ZFSet.omega.{u}) | 13 => check P.one ZFSet.omega.{u}
        | 14 => check P.one (zfNat 0) | 15 => check P.one (zfNat 1)
        | 16 => check P.one (zfNat 2) | 17 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l))
      have hfenvH : ∀ i, fenv i ∈ H := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
        · exact hPH
        · exact hLH
        · exact hrH
        · exact hσCH
        · exact hσDH
        · exact hσrkH
        · exact hσEH
        · exact hτH
        · exact hcαH
        · exact hclH
        · exact hcclH
        · exact hccbH
        · exact hcfsH
        · exact hcωH
        · exact hc0H
        · exact hc1H
        · exact hc2H
        · exact hcsnH
        · exact hctuH
      have hf := (hφ_f hθM hθReg hωθ P hPH hLH fenv rfl rfl hfenvH).mp (by
        have heq : (fun
            | 0 => P.P | 1 => P.le | 2 => r
            | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => τ
            | 8 => check P.one α | 9 => check P.one (zfNat l)
            | 10 => check P.one (codeLabel (zfNat l)) | 11 => check P.one (codeBase (zfNat l))
            | 12 => check P.one (finSeqs ZFSet.omega.{u}) | 13 => check P.one ZFSet.omega.{u}
            | 14 => check P.one (zfNat 0) | 15 => check P.one (zfNat 1)
            | 16 => check P.one (zfNat 2) | 17 => check P.one snocGraph.{u}
            | _ => check P.one (tuples M.carrier X (zfNat l))) = fenv :=
          funext fun i ↦ by
            rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
              <;> rfl
        have hcast : ∀ {g : ℕ → ZFSet.{u}}, g = fenv →
            Realize { z | z ∈ H } φ_f g → Realize { z | z ∈ H } φ_f fenv := by
          rintro _ rfl h; exact h
        exact hcast heq hrf)
      have hfeq : (fun i ↦ fenv (i + 3)) = (fun
          | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
          | 5 => check P.one α | 6 => check P.one (zfNat l)
          | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
          | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
          | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
          | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
          | _ => check P.one (tuples M.carrier X (zfNat l))) :=
        funext fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
      have hfc : ∀ {g : ℕ → ZFSet.{u}}, (fun i ↦ fenv (i + 3)) = g →
          D0F.Forces P d0f_borelEval r (fun i ↦ fenv (i + 3)) →
          D0F.Forces P d0f_borelEval r g := by rintro _ rfl h; exact h
      exact ⟨hα1, hαo, σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
        hisName_of_sub hsC, hisName_of_sub hsD, hisName_of_sub hsrk, hisName_of_sub hsE,
        hsC, hsD, hsrk, hsE, haC, haD, hark, hfc hfeq hf⟩
    · rintro ⟨hα1, hαo, σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
        _, _, _, _, hsC, hsD, hsrk, hsE, haC, haD, hark, hf⟩
      have hαH : α ∈ H := hH _ hαH_1 hα1
      let fenv : ℕ → ZFSet.{u} := fun
        | 0 => P.P | 1 => P.le | 2 => r
        | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => τ
        | 8 => check P.one α | 9 => check P.one (zfNat l)
        | 10 => check P.one (codeLabel (zfNat l)) | 11 => check P.one (codeBase (zfNat l))
        | 12 => check P.one (finSeqs ZFSet.omega.{u}) | 13 => check P.one ZFSet.omega.{u}
        | 14 => check P.one (zfNat 0) | 15 => check P.one (zfNat 1)
        | 16 => check P.one (zfNat 2) | 17 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l))
      have hfenvH : ∀ i, fenv i ∈ H := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
        · exact hPH
        · exact hLH
        · exact hrH
        · exact hσCH
        · exact hσDH
        · exact hσrkH
        · exact hσEH
        · exact hτH
        · exact hck_memH _ (TransitiveModel.trans aleph1In_mem hα1) hαH
        · exact hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l)) (hparamsH 4)
        · exact hck_memH _ (codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
            (hparamsH 5)
        · exact hck_memH _ (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
            (hparamsH 6)
        · exact hck_memH _ (finSeqs_mem_of_mem omega_mem) (hparamsH 7)
        · exact hck_memH _ omega_mem (hparamsH 8)
        · exact hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)) (hparamsH 9)
        · exact hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)) (hparamsH 10)
        · exact hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) (hparamsH 11)
        · exact hck_memH _ ((mem_heredCardLtIn hθM hθReg.1).mp hsnocH).1 (hparamsH 12)
        · exact hck_memH _
            (tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
            (hparamsH 13)
      have hfeq : (fun
          | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
          | 5 => check P.one α | 6 => check P.one (zfNat l)
          | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
          | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
          | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
          | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
          | _ => check P.one (tuples M.carrier X (zfNat l))) = (fun i ↦ fenv (i + 3)) :=
        funext fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
      have hfc : ∀ {g : ℕ → ZFSet.{u}}, g = (fun i ↦ fenv (i + 3)) →
          D0F.Forces P d0f_borelEval r g →
          D0F.Forces P d0f_borelEval r (fun i ↦ fenv (i + 3)) := by rintro _ rfl h; exact h
      have hrf := (hφ_f hθM hθReg hωθ P hPH hLH fenv rfl rfl hfenvH).mpr (hfc hfeq hf)
      exact ⟨hαH, hαo, (hα_iff α hαH hαo).mpr hα1,
        σ_C, hσCH, σ_D, hσDH, σ_rk, hσrkH, σ_E, hσEH,
        hsC, hsD, hsrk, hsE, haC, haD, hark,
        check P.one α, hck_memH _ (TransitiveModel.trans aleph1In_mem hα1) hαH, rfl,
        check P.one (zfNat l), hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
          (hparamsH 4), rfl,
        check P.one (codeLabel (zfNat l)), hck_memH _
          (codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) (hparamsH 5), rfl,
        check P.one (codeBase (zfNat l)), hck_memH _
          (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) (hparamsH 6), rfl,
        check P.one (finSeqs ZFSet.omega.{u}), hck_memH _ (finSeqs_mem_of_mem omega_mem)
          (hparamsH 7), rfl,
        check P.one ZFSet.omega.{u}, hck_memH _ omega_mem (hparamsH 8), rfl,
        check P.one (zfNat 0), hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
          (hparamsH 9), rfl,
        check P.one (zfNat 1), hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
          (hparamsH 10), rfl,
        check P.one (zfNat 2), hck_memH _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
          (hparamsH 11), rfl,
        check P.one snocGraph.{u}, hck_memH _ ((mem_heredCardLtIn hθM hθReg.1).mp hsnocH).1
          (hparamsH 12), rfl,
        check P.one (tuples M.carrier X (zfNat l)), hck_memH _
          (tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
          (hparamsH 13), rfl, hrf⟩
  -- Build a maximal antichain `A ⊆ D_good` in `M`, then reflect `A ∈ N`!
  have hHm : H ∈ M.carrier := heredCardLtIn_mem hθM
  have hrel_H : ∀ ψ : ZFFormula, DefinablePred M.carrier fun ρ ↦ Realize { z | z ∈ H } ψ ρ := by
    intro ψ; induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M.carrier⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M.carrier⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih
  have hD_m : ZFSet.sep GoodR P.P ∈ M.carrier := by
    have hdef : Definable1 M.carrier fun r ↦ Realize { z | z ∈ H } φG (envCons r params) :=
      Tools.definable1_of_pred_params (hrel_H φG)
        (fun i ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hparamsH i)).1)
    have hseq : ZFSet.sep GoodR P.P =
        ZFSet.sep (fun r ↦ Realize { z | z ∈ H } φG (envCons r params)) P.P :=
      ZFSet.ext fun r ↦ by
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        exact and_congr_right fun hr ↦ (hφG_iff r (hH _ hPH hr)).symm
    exact hseq ▸ sep_mem_of_definable hdef P.P_mem
  obtain ⟨A₀, hA₀_anti, hA₀_sub, hA₀_max⟩ :=
    exists_max_antichain_in_subset P hD_m ZFSet.sep_subset
  have hA₀_H : A₀ ∈ H := by
    obtain ⟨hA₀m, hA₀a⟩ := (mem_antichainsIn P).mp hA₀_anti
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hA₀m
      (fun a ha ↦ hH _ hPH (hA₀a.1 ha)) ⟨ZFSet.omega, hωθ, hccc A₀ hA₀m hA₀a⟩
  -- Formula asserting `A` is a maximal antichain in `D_good`.
  have hmaxA_ht : HThetaFormula M.carrier θ fun ρ ↦
      (∀ r ∈ ρ 0, Realize { z | z ∈ H } φG (envCons r (fun i ↦ ρ (i + 1)))) ∧
      (∀ r₁ ∈ ρ 0, ∀ r₂ ∈ ρ 0, r₁ ≠ r₂ →
        ¬ ∃ v ∈ ρ 1, ZFSet.pair v r₁ ∈ ρ 2 ∧ ZFSet.pair v r₂ ∈ ρ 2) ∧
      ∀ r ∈ ρ 1, Realize { z | z ∈ H } φG (envCons r (fun i ↦ ρ (i + 1))) →
        ∃ a ∈ ρ 0, ∃ v ∈ ρ 1, ZFSet.pair v r ∈ ρ 2 ∧ ZFSet.pair v a ∈ ρ 2 := by
    have h1 : HThetaFormula M.carrier θ fun ρ ↦
        ∀ r ∈ ρ 0, Realize { z | z ∈ H } φG (envCons r (fun i ↦ ρ (i + 1))) :=
      ⟨.all (.imp (.mem 0 1) (φG.reindex fun | 0 => 0 | n + 1 => n + 2)), fun ρ hρ ↦ by
        simp only [realize_all, realize_imp, realize_mem, realize_reindex, Set.mem_ofPred_eq,
          envCons_zero, envCons_succ]
        have hsh : ∀ r, (envCons r ρ ∘ fun | 0 => 0 | n + 1 => n + 2) =
            envCons r (fun i ↦ ρ (i + 1)) := fun r ↦ funext fun i ↦ by cases i <;> rfl
        exact forall_congr' fun r ↦ ⟨fun h hr ↦ (hsh r) ▸ h (hH _ (hρ 0) hr) hr,
          fun h _ hr ↦ (hsh r).symm ▸ h hr⟩⟩
    have h2 : HThetaFormula M.carrier θ fun ρ ↦
        ∀ r₁ ∈ ρ 0, ∀ r₂ ∈ ρ 0, r₁ ≠ r₂ →
          ¬ ∃ v ∈ ρ 1, ZFSet.pair v r₁ ∈ ρ 2 ∧ ZFSet.pair v r₂ ∈ ρ 2 := by htheta_auto
    have h3 : HThetaFormula M.carrier θ fun ρ ↦
        ∀ r ∈ ρ 1, Realize { z | z ∈ H } φG (envCons r (fun i ↦ ρ (i + 1))) →
          ∃ a ∈ ρ 0, ∃ v ∈ ρ 1, ZFSet.pair v r ∈ ρ 2 ∧ ZFSet.pair v a ∈ ρ 2 := by
      have hc : HThetaFormula M.carrier θ fun ρ ↦
          ∃ a ∈ ρ 1, ∃ v ∈ ρ 2, ZFSet.pair v (ρ 0) ∈ ρ 3 ∧ ZFSet.pair v a ∈ ρ 3 := by htheta_auto
      obtain ⟨φc', hφc'⟩ := hc
      refine ⟨.all (.imp (.mem 0 2)
        (.imp (φG.reindex fun | 0 => 0 | n + 1 => n + 2) φc')), fun ρ hρ ↦ by
        simp only [realize_all, realize_imp, realize_mem, realize_reindex, Set.mem_ofPred_eq,
          envCons_zero, envCons_succ]
        have hsh : ∀ r, (envCons r ρ ∘ fun | 0 => 0 | n + 1 => n + 2) =
            envCons r (fun i ↦ ρ (i + 1)) := fun r ↦ funext fun i ↦ by cases i <;> rfl
        refine forall_congr' fun r ↦ ⟨fun h hr hG ↦ ?_, fun h hrH hr hG ↦ ?_⟩
        · have hrH := hH _ (hρ 1) hr
          exact (hφc' (envCons r ρ) fun i ↦ by cases i <;> [exact hrH; exact hρ _]).mp
            (h hrH hr ((hsh r).symm ▸ hG))
        · exact (hφc' (envCons r ρ) fun i ↦ by cases i <;> [exact hrH; exact hρ _]).mpr
            (h hr ((hsh r) ▸ hG))⟩
    exact h1.and (h2.and h3)
  obtain ⟨φMA, hφMA⟩ := hmaxA_ht
  obtain ⟨A, hAN, hAM⟩ := elemSubmodel_witness hEl (φ := φMA) (ρ := params) hparamsN
    ⟨A₀, hA₀_H, (hφMA (envCons A₀ params)
      (fun i ↦ by cases i <;> [exact hA₀_H; exact hparamsH _])).mpr
      ⟨fun r hr ↦ (hφG_iff r (hH _ hA₀_H hr)).mpr (ZFSet.mem_sep.mp (hA₀_sub hr)).2,
       fun r₁ hr₁ r₂ hr₂ hne ↦ ((mem_antichainsIn P).mp hA₀_anti).2.2 r₁ hr₁ r₂ hr₂ hne,
       fun r hr hG ↦ hA₀_max r (ZFSet.mem_sep.mpr ⟨hr, (hφG_iff r (hH _ hPH hr)).mp hG⟩)⟩⟩
  have hAH := hEl.1 hAN
  have hAm : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨hA_gd, hA_di, hA_mx⟩ :=
    (hφMA (envCons A params) (fun i ↦ by cases i <;> [exact hAH; exact hparamsH _])).mp hAM
  have hA_subP : A ⊆ P.P := fun r hr ↦ ((hφG_iff r (hH _ hAH hr)).mp (hA_gd r hr)).1
  have hA_anti : P.IsAntichain A := ⟨hA_subP, fun r₁ hr₁ r₂ hr₂ hne ↦ hA_di r₁ hr₁ r₂ hr₂ hne⟩
  have hA_cnt : IsCountableIn M.carrier A := hccc A hAm hA_anti
  have hA_subN : A ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hAN hA_cnt
  refine ⟨A, hAN, hA_subP, hA_anti, hA_cnt, ?_, ?_⟩
  · intro q hq
    obtain ⟨r, hrP, hrq, hrest⟩ := hdense q hq
    obtain ⟨a, haA, hca⟩ := hA_mx r hrP ((hφG_iff r (hH _ hPH hrP)).mpr ⟨hrP, hrest⟩)
    obtain ⟨v, hv, hvr, hva⟩ := hca
    exact ⟨a, haA, v, hv, P.le_trans hvr hrq, hva⟩
  · intro r hrA
    have hrN := hA_subN hrA
    have hrH := hEl.1 hrN
    -- Peel the 5 existential quantifiers of `φ_wit = .ex^5 φ_B` directly into `N`.
    have h1_ex : ∃ α ∈ H, Realize { z | z ∈ H } (.ex (.ex (.ex (.ex φ_B))))
        (envCons α (envCons r params)) := by
      have := ((realize_and _ _ _ _).mp (hA_gd r hrA)).2
      exact (realize_ex _ _ _).mp this
    obtain ⟨α, hαN, h2_ex⟩ := elemSubmodel_witness hEl
      (fun i ↦ by cases i <;> [exact hrN; exact hparamsN _]) h1_ex
    have hαH := hEl.1 hαN
    obtain ⟨σ_C, hσCN, h3_ex⟩ := elemSubmodel_witness hEl
      (fun i ↦ by
        rcases i with _ | _ | i
        · exact hαN
        · exact hrN
        · exact hparamsN i)
      ((realize_ex _ _ _).mp h2_ex)
    have hσCH := hEl.1 hσCN
    obtain ⟨σ_D, hσDN, h4_ex⟩ := elemSubmodel_witness hEl
      (fun i ↦ by
        rcases i with _ | _ | _ | i
        · exact hσCN
        · exact hαN
        · exact hrN
        · exact hparamsN i)
      ((realize_ex _ _ _).mp h3_ex)
    have hσDH := hEl.1 hσDN
    obtain ⟨σ_rk, hσrkN, h5_ex⟩ := elemSubmodel_witness hEl
      (fun i ↦ by
        rcases i with _ | _ | _ | _ | i
        · exact hσDN
        · exact hσCN
        · exact hαN
        · exact hrN
        · exact hparamsN i)
      ((realize_ex _ _ _).mp h4_ex)
    have hσrkH := hEl.1 hσrkN
    obtain ⟨σ_E, hσEN, hB_sat⟩ := elemSubmodel_witness hEl
      (fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | i
        · exact hσrkN
        · exact hσDN
        · exact hσCN
        · exact hαN
        · exact hrN
        · exact hparamsN i)
      ((realize_ex _ _ _).mp h5_ex)
    have hσEH := hEl.1 hσEN
    have hB := (hφ_B (envCons σ_E (envCons σ_rk (envCons σ_D (envCons σ_C
      (envCons α (envCons r params)))))) (fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | i
        · exact hσEH
        · exact hσrkH
        · exact hσDH
        · exact hσCH
        · exact hαH
        · exact hrH
        · exact hparamsH i)).mp hB_sat
    simp only [envCons_zero, envCons_succ, params] at hB
    have hαo := hB.1
    have hα1 : α ∈ aleph1In M.carrier :=
      mem_aleph1In_of_isCountableIn ((mem_heredCardLtIn hθM hθReg.1).mp hαH).1 hαo hB.2.1
    have hsC := hB.2.2.1; have hsD := hB.2.2.2.1
    have hsrk : σ_rk ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)))
        P.P := fun z hz ↦ by
      obtain ⟨u, hu, p, hp, he⟩ := hB.2.2.2.2.1 z hz
      exact he ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨u, hu, rfl⟩⟩, hp⟩
    have hsE : σ_E ⊆ ZFSet.prod (dom (check P.one
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) (tuples M.carrier X (zfNat l))))) P.P :=
      fun z hz ↦ by
        obtain ⟨u, hu, p, hp, he⟩ := hB.2.2.2.2.2.1 z hz
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨u, hu, rfl⟩⟩, hp⟩
    have haC := hB.2.2.2.2.2.2.1; have haD := hB.2.2.2.2.2.2.2.1
    have hark := hB.2.2.2.2.2.2.2.2.1
    have hfor : d0f_borelEval.Forces P r (fun
        | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
        | 5 => check P.one α | 6 => check P.one (zfNat l)
        | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
        | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
        | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
        | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l))) := by
      obtain ⟨cα, hcαH, rfl, cl, hclH, rfl, ccl, hcclH, rfl, ccb, hccbH, rfl,
        cfs, hcfsH, rfl, cω, hcωH, rfl, c0, hc0H, rfl, c1, hc1H, rfl,
        c2, hc2H, rfl, csn, hcsnH, rfl, ctu, hctuH, rfl, hrf⟩ := hB.2.2.2.2.2.2.2.2.2
      let fenv : ℕ → ZFSet.{u} := fun
        | 0 => P.P | 1 => P.le | 2 => r
        | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => τ
        | 8 => check P.one α | 9 => check P.one (zfNat l)
        | 10 => check P.one (codeLabel (zfNat l)) | 11 => check P.one (codeBase (zfNat l))
        | 12 => check P.one (finSeqs ZFSet.omega.{u}) | 13 => check P.one ZFSet.omega.{u}
        | 14 => check P.one (zfNat 0) | 15 => check P.one (zfNat 1)
        | 16 => check P.one (zfNat 2) | 17 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l))
      have hrf' := (hφ_f hθM hθReg hωθ P hPH hLH fenv rfl rfl (fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
        · exact hPH
        · exact hLH
        · exact hrH
        · exact hσCH
        · exact hσDH
        · exact hσrkH
        · exact hσEH
        · exact hτH
        · exact hcαH
        · exact hclH
        · exact hcclH
        · exact hccbH
        · exact hcfsH
        · exact hcωH
        · exact hc0H
        · exact hc1H
        · exact hc2H
        · exact hcsnH
        · exact hctuH)).mp (by
          have heq : (fun
              | 0 => P.P | 1 => P.le | 2 => r
              | 3 => σ_C | 4 => σ_D | 5 => σ_rk | 6 => σ_E | 7 => τ
              | 8 => check P.one α | 9 => check P.one (zfNat l)
              | 10 => check P.one (codeLabel (zfNat l)) | 11 => check P.one (codeBase (zfNat l))
              | 12 => check P.one (finSeqs ZFSet.omega.{u}) | 13 => check P.one ZFSet.omega.{u}
              | 14 => check P.one (zfNat 0) | 15 => check P.one (zfNat 1)
              | 16 => check P.one (zfNat 2) | 17 => check P.one snocGraph.{u}
              | _ => check P.one (tuples M.carrier X (zfNat l))) = fenv :=
            funext fun i ↦ by
              rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ |
                _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
          have hcast : ∀ {g : ℕ → ZFSet.{u}}, g = fenv →
              Realize { z | z ∈ H } φ_f g → Realize { z | z ∈ H } φ_f fenv := by
            rintro _ rfl h; exact h
          exact hcast heq hrf)
      have hfeq : (fun i ↦ fenv (i + 3)) = (fun
          | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
          | 5 => check P.one α | 6 => check P.one (zfNat l)
          | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
          | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
          | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
          | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
          | _ => check P.one (tuples M.carrier X (zfNat l))) :=
        funext fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
      have hfc : ∀ {g : ℕ → ZFSet.{u}}, (fun i ↦ fenv (i + 3)) = g →
          D0F.Forces P d0f_borelEval r (fun i ↦ fenv (i + 3)) →
          D0F.Forces P d0f_borelEval r g := by rintro _ rfl h; exact h
      exact hfc hfeq hrf'
    have hG_wit := (⟨hαo, hB.2.1, hsC, hsD, hsrk, hsE, haC, haD, hark, hfor⟩ :
      α.IsOrdinal ∧ IsCountableIn M.carrier α ∧
      σ_C ⊆ ZFSet.prod (dom (check P.one (codeBase (zfNat l)))) P.P ∧
      σ_D ⊆ ZFSet.prod (dom (check P.one (finSeqs ZFSet.omega.{u}))) P.P ∧
      σ_rk ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α))) P.P ∧
      σ_E ⊆ ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u})
        (tuples M.carrier X (zfNat l))))) P.P ∧
      HasAntichainFibers P (codeBase (zfNat l)) σ_C ∧
      HasAntichainFibers P (finSeqs ZFSet.omega.{u}) σ_D ∧
      HasAntichainFibers P (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) σ_rk ∧
      d0f_borelEval.Forces P r (fun
        | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
        | 5 => check P.one α | 6 => check P.one (zfNat l)
        | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
        | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
        | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
        | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
        | _ => check P.one (tuples M.carrier X (zfNat l))))
    have hσCn : IsName P.P σ_C := isName_iff.mpr fun z hz ↦ by
      obtain ⟨d, hd, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG_wit.2.2.1 hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hd; obtain ⟨u, _, hce⟩ := mem_check.mp hx
      exact ⟨d, p, rfl, hp, (ZFSet.pair_inj.mp hce).1 ▸ isName_check P.one_mem_P u⟩
    have hσDn : IsName P.P σ_D := isName_iff.mpr fun z hz ↦ by
      obtain ⟨d, hd, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG_wit.2.2.2.1 hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hd; obtain ⟨u, _, hce⟩ := mem_check.mp hx
      exact ⟨d, p, rfl, hp, (ZFSet.pair_inj.mp hce).1 ▸ isName_check P.one_mem_P u⟩
    have hσrkn : IsName P.P σ_rk := isName_iff.mpr fun z hz ↦ by
      obtain ⟨d, hd, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG_wit.2.2.2.2.1 hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hd; obtain ⟨u, _, hce⟩ := mem_check.mp hx
      exact ⟨d, p, rfl, hp, (ZFSet.pair_inj.mp hce).1 ▸ isName_check P.one_mem_P u⟩
    have hσEn : IsName P.P σ_E := isName_iff.mpr fun z hz ↦ by
      obtain ⟨d, hd, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG_wit.2.2.2.2.2.1 hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hd; obtain ⟨u, _, hce⟩ := mem_check.mp hx
      exact ⟨d, p, rfl, hp, (ZFSet.pair_inj.mp hce).1 ▸ isName_check P.one_mem_P u⟩
    have hαm : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα1
    have hcbm : codeBase.{u} (zfNat l) ∈ M.carrier :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
    have hfsm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have hσCm : σ_C ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hσCH).1
    have hσDm : σ_D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hσDH).1
    have hσrkm : σ_rk ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hσrkH).1
    have hσEm : σ_E ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hσEH).1
    refine ⟨α, hαN, σ_C, hσCN, σ_D, hσDN, σ_rk, hσrkN, hαo, hα1, hσCn, hσDn, hσrkn,
      hG_wit.2.2.1, hG_wit.2.2.2.1, hG_wit.2.2.2.2.1,
      isCountableIn_ran_of_antichainFibers hccc hcbm
        (by
          have h01c : IsCountableIn M.carrier ({zfNat.{u} 0, zfNat 1} : ZFSet.{u}) :=
            isCountableIn_of_subset (insert_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
              (singleton_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))))
              omega_mem (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
                (· ▸ zfNat_mem_omega 0)
                (fun h ↦ (ZFSet.mem_singleton.mp h) ▸ zfNat_mem_omega 1))
              isCountableIn_omega
          have hlm : zfNat.{u} l ∈ M.carrier :=
            TransitiveModel.trans omega_mem (zfNat_mem_omega l)
          have hlc : IsCountableIn M.carrier (zfNat.{u} l) :=
            isCountableIn_of_subset hlm omega_mem
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l)) isCountableIn_omega
          have h2c : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega.{u}
              (ZFSet.prod (zfNat l) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) :=
            isCountableIn_prod omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
              isCountableIn_omega
              (isCountableIn_prod hlm (prod_mem omega_mem omega_mem) hlc
                (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega))
          have hclc : IsCountableIn M.carrier (codeLabel (zfNat l)) :=
            isCountableIn_union
              (insert_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
                (singleton_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))))
              (sep_mem_of_definable (by
                have _ : zfNat.{u} 2 ∈ M.carrier :=
                  TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
                zfdef) (prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))))
              h01c (isCountableIn_of_subset
                (sep_mem_of_definable (by
                  have _ : zfNat.{u} 2 ∈ M.carrier :=
                    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
                  zfdef) (prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))))
                (prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem)))
                ZFSet.sep_subset h2c)
          exact isCountableIn_prod hfsm (codeLabel_mem hlm) isCountableIn_finSeqs_omega hclc)
        hσCm hG_wit.2.2.1 hG_wit.2.2.2.2.2.2.1,
      isCountableIn_ran_of_antichainFibers hccc hfsm isCountableIn_finSeqs_omega hσDm
        hG_wit.2.2.2.1 hG_wit.2.2.2.2.2.2.2.1,
      isCountableIn_ran_of_antichainFibers hccc (prod_mem hfsm hαm)
        (isCountableIn_prod hfsm hαm isCountableIn_finSeqs_omega
          (isCountableIn_of_mem_aleph1In hα1)) hσrkm
        hG_wit.2.2.2.2.1 hG_wit.2.2.2.2.2.2.2.2.1,
      fun G hG hrG ↦ ?_⟩
    let env : ℕ → ZFSet.{u} := fun
      | 0 => σ_C | 1 => σ_D | 2 => σ_rk | 3 => σ_E | 4 => τ
      | 5 => check P.one α | 6 => check P.one (zfNat l)
      | 7 => check P.one (codeLabel (zfNat l)) | 8 => check P.one (codeBase (zfNat l))
      | 9 => check P.one (finSeqs ZFSet.omega.{u}) | 10 => check P.one ZFSet.omega.{u}
      | 11 => check P.one (zfNat 0) | 12 => check P.one (zfNat 1)
      | 13 => check P.one (zfNat 2) | 14 => check P.one snocGraph.{u}
      | _ => check P.one (tuples M.carrier X (zfNat l))
    have henvM : ∀ i, env i ∈ M.carrier := fun i ↦ by
      have hck : ∀ x ∈ M.carrier, check P.one x ∈ M.carrier := fun _ hx ↦ check_mem P.one_mem hx
      match i with
      | 0 => exact hσCm | 1 => exact hσDm | 2 => exact hσrkm | 3 => exact hσEm | 4 => exact hτm
      | 5 => exact hck _ hαm
      | 6 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      | 7 => exact hck _ (codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
      | 8 => exact hck _ hcbm
      | 9 => exact hck _ hfsm
      | 10 => exact hck _ omega_mem
      | 11 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      | 12 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      | 13 => exact hck _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      | 14 => exact hck _ ((mem_heredCardLtIn hθM hθReg.1).mp hsnocH).1
      | _ + 15 =>
        exact hck _ (tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
    have henvN : ∀ i, IsName P.P (env i) := fun i ↦ by
      match i with
      | 0 => exact hσCn | 1 => exact hσDn | 2 => exact hσrkn | 3 => exact hσEn | 4 => exact hτ_is
      | 5 => exact isName_check P.one_mem_P _ | 6 => exact isName_check P.one_mem_P _
      | 7 => exact isName_check P.one_mem_P _ | 8 => exact isName_check P.one_mem_P _
      | 9 => exact isName_check P.one_mem_P _ | 10 => exact isName_check P.one_mem_P _
      | 11 => exact isName_check P.one_mem_P _ | 12 => exact isName_check P.one_mem_P _
      | 13 => exact isName_check P.one_mem_P _ | 14 => exact isName_check P.one_mem_P _
      | _ + 15 => exact isName_check P.one_mem_P _
    have hev := (D0F.truth_lemma hG d0f_borelEval henvM henvN).mpr
      ⟨r, hrG, hG_wit.2.2.2.2.2.2.2.2.2⟩
    let W := (M.extend P hG).carrier
    have hXW : X ∈ W := subset_genericExtension P hG.one_mem hXm
    have hTU_eq : tuples W X (zfNat l) = tuples M.carrier X (zfNat l) :=
      (tuples_eq hXW (zfNat_mem_omega l)).trans (tuples_eq hXm (zfNat_mem_omega l)).symm
    have hv : val G ∘ env = fun
        | 0 => val G σ_C | 1 => val G σ_D | 2 => val G σ_rk | 3 => val G σ_E | 4 => val G τ
        | 5 => α | 6 => zfNat l | 7 => codeLabel (zfNat l)
        | 8 => codeBase (zfNat l) | 9 => finSeqs ZFSet.omega.{u}
        | 10 => ZFSet.omega.{u} | 11 => zfNat 0 | 12 => zfNat 1 | 13 => zfNat 2
        | 14 => snocGraph.{u} | _ => tuples W X (zfNat l) := funext fun i ↦ by
      match i with
      | 0 | 1 | 2 | 3 | 4 => rfl
      | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 => exact val_check hG.one_mem _
      | _ + 15 => exact (val_check hG.one_mem _).trans hTU_eq.symm
    rw [hv] at hev
    exact ⟨val G σ_E, ⟨σ_E, hσEm, hσEn, rfl⟩,
      (eval_d0f_borelEval hXW (fun _ hs _ hk _ ↦ mem_snocGraph hs hk)
        (fun u hu i hi ↦ (mem_cantorRealsIn.mp
          (by
            have hXsubW : X ⊆ cantorRealsIn W := fun x hx ↦ by
              obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.mp (hXsub hx)
              exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P hG.one_mem hxm, hxf⟩
            exact hXsubW (apply_mem_codomain ((mem_tuples hXW (zfNat_mem_omega l)).mp hu) hi))).2 |>
          fun h ↦ ⟨fun z hz ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
              exact ZFSet.pair_mem_prod.mpr
                ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩,
            h.2⟩)).mp hev⟩

end TopologyByExample.Forcing.CaptureWideModels
