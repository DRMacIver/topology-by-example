/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeProof
import TopologyByExample.Forcing.CaptureHorizontal.Guided

/-!
# Elimination of binary Souslin trees in the final large-power model

Assembles `no_binary_souslin_tree_final` natively on `Elementary.PaneBridge` and
`CaptureFinal.SameAtCutData`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

private theorem isName_mono {P Q : ZFSet.{u}} (hPQ : P ⊆ Q) {σ : ZFSet.{u}} (hN : IsName P σ) :
    IsName Q σ :=
  have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
      IsName P a → IsName Q a := ord_ind fun α hαO ih a ha_rk haN ↦
    isName_iff.mpr fun z hz ↦ let ⟨b, q, he, hq, hb⟩ := isName_iff.mp haN z hz
      ⟨b, q, he, hPQ hq, ih a.rank.toZFSet
        (by rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩)
        b (by rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left (he ▸ hz)) hb⟩
  haux (insert σ.rank.toZFSet σ.rank.toZFSet) (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ
    (by rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
        exact Order.lt_succ _) hN

private theorem ctm_ext {A B : CTM.{u}} (h : A.carrier = B.carrier) : A = B := by
  cases A; cases B; congr

private theorem val_cut_eq {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (_c : Cut P Q) {H : Set ZFSet.{u}} {σ : ZFSet.{u}}
    (hN : IsName P.P σ) : val H σ = val (part P H) σ :=
  have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
      IsName P.P a → val H a = val (part P H) a := ord_ind fun α hαO ih a ha_rk haN ↦
    ZFSet.ext fun _ ↦ by
      simp only [mem_val, mem_part]
      exact ⟨fun ⟨b, q, hbq, hqH, hx⟩ ↦
          let ⟨_, _, he, hqP, hbN⟩ := isName_iff.mp haN _ hbq
          let ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          ⟨b, q, hbq, ⟨hqP, hqH⟩, (ih a.rank.toZFSet
            (by rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩)
            b (by rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq) hbN).symm.trans
              hx⟩,
        fun ⟨b, q, hbq, ⟨_, hqH⟩, hx⟩ ↦
          let ⟨_, _, he, _, hbN⟩ := isName_iff.mp haN _ hbq
          let ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          ⟨b, q, hbq, hqH, (ih a.rank.toZFSet
            (by rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩)
            b (by rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq) hbN).trans hx⟩⟩
  haux (insert σ.rank.toZFSet σ.rank.toZFSet) (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ
    (by rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
        exact Order.lt_succ _) hN

private theorem binary_souslin_descend {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {T : ZFSet.{u}} (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W) (hTW : IsBinarySouslinTreeIn W T) :
    IsBinarySouslinTreeIn V T :=
  ⟨fun t ht ↦ h1 ▸ hTW.1 t ht, hTW.2.1, hTW.2.2.1, hTW.2.2.2.1,
    fun t ht β hβ hsub ↦ hTW.2.2.2.2.1 t ht β (h1 ▸ hβ) hsub,
    fun A hAV hAT hanti ↦ by
      by_contra hunc
      exact not_hasInjectionIn_cardSuccIn (M := W) omega_mem
        (hasInjectionIn_trans aleph1In_mem (hVW hAV) omega_mem
          (by change HasInjectionIn W (aleph1In W) A; rw [← h1]
              exact HasInjectionIn.in_larger_model
                (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAV omega_mem hunc) hVW)
          (hTW.2.2.2.2.2 A (hVW hAV) hAT hanti))⟩

private theorem list_set_mem_small (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ X ∈ M.carrier, (∀ x ∈ l, x ∈ X) ∧ HasInjectionIn M.carrier X (aleph1In M.carrier) := by
  let : TransitiveModel M.carrier := M.model
  induction l with
  | nil => exact ⟨∅, empty_mem _, fun _ h ↦ (List.not_mem_nil h).elim,
      hasInjectionIn_trans (empty_mem _) omega_mem aleph1In_mem isCountableIn_empty
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  | cons a t ih =>
    obtain ⟨X, hXM, hXt, hXsz⟩ := ih fun x hx ↦ hl x (List.mem_cons_of_mem a hx)
    have haM := hl a (List.mem_cons_self ..)
    exact ⟨insert a X, insert_mem haM hXM, fun x hx ↦
      (List.mem_cons.mp hx).elim (fun h ↦ h ▸ ZFSet.mem_insert _ _)
        (fun h ↦ ZFSet.mem_insert_of_mem _ (hXt x h)),
      (ZFSet.ext fun _ ↦ by simp [ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_insert_iff] :
        ({a} : ZFSet.{u}) ∪ X = insert a X) ▸
        union_size_aleph1 (singleton_mem haM) hXM (singleton_size_aleph1 haM) hXsz⟩

private theorem bridge_fixes_aleph2In {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K : ZFSet.{u}} (b : PaneBridge V V θ K) (hκK : aleph2In V ∈ K) :
    b.map (aleph2In V) = aleph2In V := by
  have hκH := b.source.member hκK; have h1H := b.source.down hκH aleph1In_mem_aleph2In
  have hinj_sp {x : ZFSet.{u}} (hxH : x ∈ HThetaSpace V θ) :
      HasInjectionIn (HThetaSpace V θ) x (aleph1In V) ↔ HasInjectionIn V x (aleph1In V) :=
    ⟨fun ⟨f, hfH, hff, hfi⟩ ↦ ⟨f, b.source.sub hfH, hff, hfi⟩,
     fun ⟨f, hfV, hff, hfi⟩ ↦ by
      obtain ⟨hxV, μ, hμθ, hμx⟩ := (mem_heredCardLtIn b.source.mem b.source.regular.1).mp hxH
      exact ⟨f, mem_heredCardLtIn_of_subset b.source.mem b.source.regular b.source.omega hfV
        (fun _ hp ↦ let ⟨_, ha, _, hc, e⟩ := ZFSet.mem_prod.mp (hff.1 hp)
          e ▸ pair_mem_heredCardLtIn b.source.mem b.source.regular b.source.omega
            (b.source.down hxH ha) (b.source.down h1H hc))
        ⟨μ, hμθ, hasInjectionIn_trans hfV hxV (TransitiveModel.trans b.source.mem hμθ)
          ⟨ZFSet.pairSep (fun p a ↦ ∃ c ∈ aleph1In V, p = ZFSet.pair a c) f x,
            pairSep_mem (by have := aleph1In_mem (M := V); zfdef) hfV hxV,
            ⟨Filling.pairSep_subset, fun _ hp ↦ by
              obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
              exact ⟨a, Filling.pair_mem_pairSep.mpr ⟨hp, ha, c, hc, rfl⟩,
                fun _ ha' ↦ (ZFSet.pair_inj.mp
                  (Filling.pair_mem_pairSep.mp ha').2.2.choose_spec.2).1.symm⟩⟩,
            fun _ _ _ _ a ha h1 h2 ↦ by
              obtain ⟨hp₁, _, c₁, _, rfl⟩ := Filling.pair_mem_pairSep.mp h1
              obtain ⟨hp₂, _, c₂, _, he⟩ := Filling.pair_mem_pairSep.mp h2
              rw [he] at hp₂ ⊢
              exact congrArg (ZFSet.pair a) ((hff.2 a ha).unique hp₁ hp₂)⟩
          (hasInjectionIn_trans hxV (tc_mem hxV) (TransitiveModel.trans b.source.mem hμθ)
            (hasInjectionIn_of_subset hxV (subset_tc x)) hμx)⟩, hff, hfi⟩⟩
  obtain ⟨φO, hφO⟩ := (PureDelta0.isOrdinal 0).toPureFormula
  have hpm (a c f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ρ c) ∈ ρ f :=
    PureDelta0.pair_mem a c f
  have hφI_spec : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ∃ f ∈ T, IsInjection (ρ 0) (ρ 1) f :=
    ((PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 1 (PureDelta0.ball 2
      (PureDelta0.ball 4 ((hpm 2 0 3).imp
        ((hpm 1 0 3).imp (PureDelta0.eq 2 1))))))).toPureFormula.ex
  have ⟨φI, hφI⟩ := hφI_spec
  have hφAll_spec : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ∀ y ∈ ρ 0, ∃ f ∈ T, IsInjection y (ρ 1) f :=
    PureFormula.ball 0 (hφI_spec.reindex fun | 0 => 0 | 1 => 2 | n => n)
  have ⟨φAll, hφAll⟩ := hφAll_spec
  have h1K := b.pane.first; have hmκH := b.image hκK
  have hmκO : (b.map (aleph2In V)).IsOrdinal :=
    (hφO (HThetaSpace V θ) (fun _ _ x y ↦ b.target.down x y) _ fun _ ↦ hmκH).mp
      ((b.transfer φO (fun _ ↦ aleph2In V) fun _ ↦ hκK).mp
        ((hφO (HThetaSpace V θ) (fun _ _ x y ↦ b.source.down x y) _ fun _ ↦ hκH).mpr
          isOrdinal_aleph2In))
  have h0H := b.source.down h1H (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In)
  have hno_κ : ¬ HasInjectionIn (HThetaSpace V θ) (aleph2In V) (aleph1In V) :=
    fun h ↦ not_hasInjectionIn_cardSuccIn aleph1In_mem ((hinj_sp hκH).mp h)
  have hm_env : b.map ∘ envOfList [aleph2In V, aleph1In V] =
      envOfList [b.map (aleph2In V), aleph1In V] := funext fun i ↦ by
    rcases i with _ | _ | _; exacts [rfl, b.first_fix, b.empty]
  rcases ZFSet.IsOrdinal.mem_trichotomous hmκO (isOrdinal_aleph2In (M := V)) with hlt | heq | hgt
  · have h1 := (hφI (HThetaSpace V θ) (fun _ _ x y ↦ b.target.down x y)
      (envOfList [b.map (aleph2In V), aleph1In V])
      (fun i ↦ by rcases i with _ | _ | _; exacts [hmκH, h1H, h0H])).mpr
      ((hinj_sp hmκH).mpr (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hlt))
    rw [← hm_env] at h1
    exact (hno_κ ((hφI (HThetaSpace V θ) (fun _ _ x y ↦ b.source.down x y)
      (envOfList [aleph2In V, aleph1In V])
      (fun i ↦ by rcases i with _ | _ | _; exacts [hκH, h1H, h0H])).mp
      ((b.transfer φI _ fun i ↦ by
        rcases i with _ | _ | _; exacts [hκK, h1K, b.source.empty]).mpr h1))).elim
  · exact heq
  · have h1 := (hφAll (HThetaSpace V θ) (fun _ _ x y ↦ b.source.down x y)
      (envOfList [aleph2In V, aleph1In V])
      (fun i ↦ by rcases i with _ | _ | _; exacts [hκH, h1H, h0H])).mpr
      fun y hy ↦ (hinj_sp (b.source.down hκH hy)).mpr
        (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hy)
    have h2 := (b.transfer φAll _ fun i ↦ by
      rcases i with _ | _ | _; exacts [hκK, h1K, b.source.empty]).mp h1
    rw [hm_env] at h2
    exact (hno_κ ((hφAll (HThetaSpace V θ) (fun _ _ x y ↦ b.target.down x y)
      (envOfList [b.map (aleph2In V), aleph1In V])
      (fun i ↦ by rcases i with _ | _ | _; exacts [hmκH, h1H, h0H])).mp h2 _ hgt)).elim

private theorem bridge_record_eq_parts {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (b : PaneBridge V V θ K) {Q : ForcingPoset V} {p' l' o' : ZFSet.{u}} (hrecK : record Q ∈ K)
    (hmrec : b.map (record Q) = triple p' l' o') :
    Q.P ∈ K ∧ Q.le ∈ K ∧ b.map Q.P = p' ∧ b.map Q.le = l' := by
  obtain ⟨hP, hL⟩ := b.source.unpair hrecK; obtain ⟨hLe, h1⟩ := b.source.unpair hL
  rw [record, triple, b.pair hP hL, b.pair hLe h1] at hmrec
  simp only [triple, ZFSet.pair_inj] at hmrec; exact ⟨hP, hLe, hmrec.1, hmrec.2.1⟩

private theorem limit_aleph2In : Limit (aleph2In M.carrier) :=
  ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
      (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
   fun h ↦ ZFSet.mem_irrefl (aleph2In M.carrier).sUnion (ZFSet.mem_sUnion.mpr
     ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩

private theorem cut_old_at_kappa {N : CTM.{u}} (L : Layout N) {κ i : ZFSet.{u}}
    (hκl : Limit κ) (hκδ : κ ∈ L.δ) {H : Set ZFSet.{u}}
    (hH : IsGeneric (L.hor hκδ) H) (hi : i ∈ κ) :
    Cut (L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi)) (L.order hH) := by
  let s := L.earlier hH fun _ _ ↦ L.valid _
  rw [show L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi) = s.order hi from
      record_inj (((L.old_live hH _ _).code.symm.trans
        (L.previous_value (L.empty hH) hi).symm).trans
        (s.code hi)),
    show L.order hH = s.result hκl.1 (L.cut_mem hH) from record_inj
      ((L.live hH).code.symm.trans (L.at_limit hH hκl fun _ _ ↦ L.valid _).code)]
  exact s.toResult hκl.1 (L.cut_mem hH) hi

private theorem ord_P_sub_of_subset {N : CTM.{u}} (L : Layout N) {κ i j : ZFSet.{u}}
    (hκδ : κ ∈ L.δ) {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκδ) H)
    (hi : i ∈ κ) (hj : j ∈ κ) (hij : i ⊆ j) :
    (L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi)).P ⊆
    (L.old hH (L.ord.mem_trans hj hκδ) ((L.ord.mem hκδ).subset_of_mem hj)).P := by
  let s := L.earlier hH fun _ _ ↦ L.valid _
  have hs1 : s.order hi = L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi) :=
    record_inj (((s.code hi).symm.trans (L.previous_value (L.empty hH) hi)).trans
      (L.old_live hH _ _).code)
  have hs2 : s.order hj = L.old hH (L.ord.mem_trans hj hκδ) ((L.ord.mem hκδ).subset_of_mem hj) :=
    record_inj (((s.code hj).symm.trans (L.previous_value (L.empty hH) hj)).trans
      (L.old_live hH _ _).code)
  exact (s.chain hi hj hij _ _ (hs1 ▸ s.code hi) (hs2 ▸ s.code hj)).sub

private theorem cast_generic_of_record {Va Vb : Set ZFSet.{u}}
    [TransitiveModel Va] [TransitiveModel Vb] (hN : Va = Vb)
    {P₁ : ForcingPoset Va} {P₂ : ForcingPoset Vb}
    (hr : record P₁ = record P₂) {H : Set ZFSet.{u}} (hG : IsGeneric P₁ H) :
    IsGeneric P₂ H := by
  subst hN; rw [← record_inj hr]; exact hG

private theorem bridge_transfer_psiHor {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    (b₁ : PaneBridge N₁.carrier N₂.carrier θ K₁) (P₁ : ForcingPoset N₁.carrier)
    (P₂ : ForcingPoset N₂.carrier) (hP₁_fits : Fits P₁ θ) (hP₂_fits : Fits P₂ θ)
    (hP₁K : P₁.P ∈ K₁) (hL₁K : P₁.le ∈ K₁) (hmP : b₁.map P₁.P = P₂.P) (hmL : b₁.map P₁.le = P₂.le)
    {p₀ cc₀ cc₁ cc₂ code₁ code₂ ηr ηT : ZFSet.{u}} (hp₀K : p₀ ∈ K₁) (hmp₀ : b₁.map p₀ = p₀)
    (hcc₀K : cc₀ ∈ K₁) (hmcc₀ : b₁.map cc₀ = cc₀) (hcc₁K : cc₁ ∈ K₁) (hmcc₁ : b₁.map cc₁ = cc₁)
    (hcc₂K : cc₂ ∈ K₁) (hmcc₂ : b₁.map cc₂ = cc₂)
    (hcodeK : code₁ ∈ K₁) (hmcode : b₁.map code₁ = code₂)
    (hηrK : ηr ∈ K₁) (hηTK : ηT ∈ K₁)
    (hF : ForcesInHTheta P₁ θ exists_psiHor.{u}.choose p₀
      (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT])) :
    ForcesInHTheta P₂ θ exists_psiHor.{u}.choose p₀
      (envOfList [cc₀, cc₁, cc₂, code₂, b₁.map ηr, b₁.map ηT]) := by
  obtain ⟨χ, hχ⟩ := Elementary.formula exists_psiHor.{u}.choose
  have h0S := b₁.source.down (ordinal_mem_heredCardLtIn b₁.source.mem b₁.source.regular.1
    b₁.source.omega) ZFSet.omega_zero
  have h0T := b₁.target.down (ordinal_mem_heredCardLtIn b₁.target.mem b₁.target.regular.1
    b₁.target.omega) ZFSet.omega_zero
  have hR₂ := (b₁.transfer χ (args P₁ p₀ (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT]))
    fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
               exacts [hP₁K, hL₁K, hp₀K, hcc₀K, hcc₁K, hcc₂K, hcodeK, hηrK, hηTK,
                 b₁.source.empty]).mp
    ((hχ P₁ hP₁_fits (b₁.source.member hp₀K) fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _
      exacts [b₁.source.member hcc₀K, b₁.source.member hcc₁K, b₁.source.member hcc₂K,
        b₁.source.member hcodeK, b₁.source.member hηrK, b₁.source.member hηTK, h0S]).mpr hF)
  rw [show b₁.map ∘ args P₁ p₀ (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT]) =
      args P₂ p₀ (envOfList [cc₀, cc₁, cc₂, code₂, b₁.map ηr, b₁.map ηT]) from funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hmP, hmL, hmp₀, hmcc₀, hmcc₁, hmcc₂, hmcode, rfl, rfl, b₁.empty]] at hR₂
  exact (hχ P₂ hP₂_fits (hmp₀ ▸ b₁.image hp₀K) fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hmcc₀ ▸ b₁.image hcc₀K, hmcc₁ ▸ b₁.image hcc₁K, hmcc₂ ▸ b₁.image hcc₂K,
      hmcode ▸ b₁.image hcodeK, b₁.image hηrK, b₁.image hηTK, h0T]).mp hR₂

private theorem cover_pair_antichain_supports {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {a : ZFSet.{u}}
    (ha : a ∈ aleph2In M.carrier) {H_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.index hg ha)) H_a)
    {J_a : Set ZFSet.{u}} (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    {T A₀ F : ZFSet.{u}} (hA₀U : A₀ ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hFM : F ∈ (M.extend _ hg).carrier)
    (hF_sz : ∀ t ∈ ((sd.toSource.layout hg).pat (sd.toSource.index hg ha)).P,
      apply F t ⊆ aleph2In M.carrier \ a ∧ IsCountableIn (M.extend _ hg).carrier (apply F t))
    (hA₀pair : IsPairAntichain
      (later (W := (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
        ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)) T A₀)
    (hA₀unc : ¬ IsCountableIn
      (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier (dom A₀)) :
    let U_a := ((sd.toSource.layout hg).world hH_a).extend _ hJ_a
    let P_a := later (W := U_a.carrier) ((sd.toSource.layout hg).patternsAt hH_a)
      (subset_genericExtension _ hJ_a.one_mem)
    ∃ A₁ ∈ U_a.carrier, ∃ C ∈ M.carrier, IsPairAntichain P_a T A₁ ∧
      ¬ IsCountableIn U_a.carrier (dom A₁) ∧ C ⊆ aleph2In M.carrier \ a ∧
      HasInjectionIn M.carrier C (aleph1In M.carrier) ∧
      (∀ x ∈ T, ∀ t ∈ P_a.P, ZFSet.pair x t ∈ A₁ → apply F t ⊆ C) := by
  let L₁ := sd.toSource.layout hg; let U_a := (L₁.world hH_a).extend _ hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  let : TransitiveModel U_a.carrier := U_a.model
  have hsub_NU : (M.extend _ hg).carrier ⊆ U_a.carrier := fun _ hx ↦
    subset_genericExtension _ hJ_a.one_mem (subset_genericExtension _ hH_a.one_mem hx)
  have hFU := hsub_NU hFM
  obtain ⟨S, hSU, hSdom, hSsz, hSunc⟩ := exists_subset_aleph1_of_not_countable (dom_mem hA₀U) hA₀unc
  obtain ⟨g, hgU, hgf, hgsub⟩ := exists_selector_of_definable
    (P := fun x t ↦ ZFSet.pair x t ∈ A₀) hSU P_a.P_mem (by zfdef) fun x hx ↦ by
    obtain ⟨t, hxt⟩ := mem_dom.mp (hSdom hx)
    exact ⟨t, (ZFSet.pair_mem_prod.mp (hA₀pair.1 hxt)).2, hxt⟩
  let A₁ := ZFSet.sep (fun z ↦ z ∈ A₀ ∧ z ∈ g) (ZFSet.prod S P_a.P)
  have hA₁U := sep_mem_of_definable (P := fun z ↦ z ∈ A₀ ∧ z ∈ g) (by zfdef)
    (prod_mem hSU P_a.P_mem)
  have hdom : dom A₁ = S := ZFSet.ext fun x ↦ by
    simp only [mem_dom]
    exact ⟨fun ⟨_, hxt⟩ ↦ (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hxt).1).1,
      fun hxS ↦ let ⟨t, hxt, _⟩ := hgf.2 x hxS
        ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hxS, (ZFSet.pair_mem_prod.mp (hgf.1 hxt)).2⟩,
          apply_eq_of_mem (isFunction_of_isFunc hgf) hxt ▸ hgsub x hxS, hxt⟩⟩⟩
  have hSdef : Definable2 U_a.carrier fun x u ↦ u = apply F (apply g x) :=
    (by zfdef [CaptureIteration.apply_def (V := U_a.carrier)] : Definable2 U_a.carrier fun x u ↦
      ∃ t ∈ U_a.carrier, t = apply g x ∧ u = apply F t).of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, ht, hu⟩ ↦ hu.trans (congrArg (apply F) ht),
        fun hu ↦ ⟨_, apply_mem hgU (hρ 0), rfl, hu⟩⟩
  obtain ⟨SR, hSRU, hSRiff⟩ := replacement_of_definable hSdef hSU fun x hx ↦
    ⟨_, ⟨apply_mem hFU (apply_mem hgU (TransitiveModel.trans hSU hx)), rfl⟩, fun _ h ↦ h.2⟩
  let Hfn := ZFSet.pairSep (fun x u ↦ u = apply F (apply g x)) S SR
  have hHfnU := pairSep_mem hSdef hSU hSRU
  have hHfunc : S.IsFunc SR Hfn := ⟨Filling.pairSep_subset, fun x hx ↦
    ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, (hSRiff _).mpr
      ⟨apply_mem hFU (apply_mem hgU (TransitiveModel.trans hSU hx)), x, hx, rfl⟩, rfl⟩,
      fun _ hu ↦ (Filling.pair_mem_pairSep.mp hu).2.2⟩⟩
  obtain ⟨C, hCM, hCsub, hsuppC, hCsz⟩ := ground_cover_three_step sd hg hX₁ ha hH_a hJ_a
    (sdiff_mem aleph2In_mem (TransitiveModel.trans aleph2In_mem ha))
    (sUnion_mem (ran_mem hHfnU))
    (fun _ hα ↦ by
      obtain ⟨_, huR, hαu⟩ := ZFSet.mem_sUnion.mp hα; obtain ⟨x, hx⟩ := mem_ran.mp huR
      obtain ⟨hxS, -, rfl⟩ := Filling.pair_mem_pairSep.mp hx
      obtain ⟨t, hxt, -⟩ := hgf.2 x hxS
      exact (hF_sz t (ZFSet.pair_mem_prod.mp (hgf.1 hxt)).2).1
        (apply_eq_of_mem (isFunction_of_isFunc hgf) hxt ▸ hαu))
    (hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hSU hSsz hHfnU (isFunction_of_isFunc hHfunc) (dom_eq_of_isFunc hHfunc) fun x hx ↦ by
        obtain ⟨t, hxt, -⟩ := hgf.2 x hx; have htP := (ZFSet.pair_mem_prod.mp (hgf.1 hxt)).2
        obtain ⟨u, hu, -⟩ := hHfunc.2 x hx
        rw [apply_eq_of_mem (isFunction_of_isFunc hHfunc) hu, (Filling.pair_mem_pairSep.mp hu).2.2,
          apply_eq_of_mem (isFunction_of_isFunc hgf) hxt]
        obtain ⟨ι, hιN, hιf⟩ := (hF_sz t htP).2
        exact hasInjectionIn_trans (apply_mem hFU (TransitiveModel.trans P_a.P_mem htP))
          omega_mem aleph1In_mem ⟨ι, hsub_NU hιN, hιf⟩
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact ⟨A₁, hA₁U, C, hCM,
    ⟨fun _ hz ↦ hA₀pair.1 (ZFSet.mem_sep.mp hz).2.1,
     fun x₁ h1 t₁ ht₁ x₂ h2 t₂ ht₂ hx1 hx2 hne hc ht ↦
       hA₀pair.2 x₁ h1 t₁ ht₁ x₂ h2 t₂ ht₂ (ZFSet.mem_sep.mp hx1).2.1 (ZFSet.mem_sep.mp hx2).2.1
         hne hc ht⟩,
    hdom ▸ hSunc, hCsub, hCsz, fun x _ t ht hxt _ hα ↦ by
      obtain ⟨hpr, -, hxg⟩ := ZFSet.mem_sep.mp hxt
      have hxS := (ZFSet.pair_mem_prod.mp hpr).1
      have hgt := apply_eq_of_mem (isFunction_of_isFunc hgf) hxg
      exact hsuppC (ZFSet.mem_sUnion.mpr ⟨apply F t, mem_ran.mpr ⟨x,
        Filling.pair_mem_pairSep.mpr ⟨hxS, (hSRiff _).mpr
          ⟨apply_mem hFU (TransitiveModel.trans P_a.P_mem ht), x, hxS, by rw [hgt]⟩,
          by rw [hgt]⟩⟩, hα⟩)⟩

/-- Helper: Step 1 data locating a putative final binary Souslin tree `T` at a cut `i₁ < κ`. -/
private theorem locate_tree_data {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T : ZFSet.{u}} (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    let κ := aleph2In M.carrier; let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ κ, ∃ i₁, ∃ hi₁κ : i₁ ∈ κ, i_star ⊆ i₁ ∧
      ∃ τ_T r₀ p₀ η_T η_r₀ ρ_T ρ_r₀ ρ_p₀ : ZFSet.{u},
        let hi_s := sd.toSource.index hg hi_star; let hi₁δ := sd.toSource.index hg hi₁κ
        let hH_s := (L₁.cut hi_s hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
        let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
        τ_T ∈ (L₁.world hH_s).carrier ∧ IsName (L₁.order hH_s).P τ_T ∧
        IsName (L₁.order hH_i₁).P τ_T ∧ val J_κ τ_T = T ∧
        r₀ ∈ (L₁.order hH_s).P ∧ r₀ ∈ (L₁.order hH_i₁).P ∧ r₀ ∈ J_κ ∧
        p₀ ∈ (L₁.hor hi₁δ).P ∧ p₀ ∈ H_κ ∧
        η_T ∈ (M.extend R hg).carrier ∧ IsName (L₁.hor hi₁δ).P η_T ∧
        val (part (L₁.hor hi₁δ) H_κ) η_T = τ_T ∧ IsName (L₁.hor hκδ).P η_T ∧ val H_κ η_T = τ_T ∧
        η_r₀ ∈ (M.extend R hg).carrier ∧ IsName (L₁.hor hi₁δ).P η_r₀ ∧
        val (part (L₁.hor hi₁δ) H_κ) η_r₀ = r₀ ∧ IsName (L₁.hor hκδ).P η_r₀ ∧ val H_κ η_r₀ = r₀ ∧
        ρ_T ∈ M.carrier ∧ IsName R.P ρ_T ∧ val G ρ_T = η_T ∧
        ρ_r₀ ∈ M.carrier ∧ IsName R.P ρ_r₀ ∧ val G ρ_r₀ = η_r₀ ∧
        ρ_p₀ ∈ M.carrier ∧ IsName R.P ρ_p₀ ∧ val G ρ_p₀ = p₀ ∧
        Forces (L₁.hor hκδ) exists_unbounded_psiHor.{u}.choose p₀
          (envOfList [L₁.code κ, η_r₀,
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T]) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem; let κ := aleph2In M.carrier
  let N₁ := M.extend R hg; let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  obtain ⟨i₀, hi₀, hi₀δ, τ_T, hτ_W₀, hτ_N₀, hτ_Nκ, hτVal, -, -⟩ :=
    exists_tree_name_below_cut sd hg hX₁ hH_κ hJ_κ hTU hT
      (L₁.order hH_κ).one_mem_P (L₁.hor hκδ).one_mem_P
  obtain ⟨r₀, hr₀_Jκ, hFr₀⟩ := exists_unbounded_tree_forcing sd hg hX₁ hH_κ hJ_κ
    ((L₁.cut hi₀δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₀)).extension H_κ hτ_W₀) hτ_Nκ hτVal hT
  have hκδ_N : aleph2In N₁.carrier ∈ L₁.δ := by rw [sd.toSource.second hg]; exact hκδ
  have hH_κ_N : IsGeneric (L₁.hor hκδ_N) H_κ :=
    (show L₁.hor hκδ_N = L₁.hor hκδ by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _; congr 1
      exact sd.toSource.second hg).symm ▸ hH_κ
  have h2W_N := aleph2In_eq_of_aleph2CC _ (hasAleph2CC_of_hasCCC ((sd.chainAt hg).hor_ccc hκδ_N))
    hH_κ_N (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ_N) hH_κ_N)
  obtain ⟨i_r, hi_r, hr₀_ir⟩ := exists_ord_cut_below hκδ_N
    (by rw [sd.toSource.second hg]; exact limit_aleph2In)
    hH_κ_N h2W_N (by
      have hh : ∀ {a b : ZFSet.{u}} (hi : a = b) (h₁ : a ∈ L₁.δ) (h₂ : b ∈ L₁.δ)
          (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ),
          (L₁.order g₁).P = (L₁.order g₂).P := by intro _ _ hi _ _ _ _; subst hi; rfl
      rw [hh (sd.toSource.second hg) hκδ_N hκδ hH_κ_N hH_κ]; exact hJ_κ.subset hr₀_Jκ)
  have hi_rκ : i_r ∈ κ := by
    change i_r ∈ aleph2In M.carrier; rw [← sd.toSource.second hg]; exact hi_r
  have hord_u {x y : ZFSet.{u}} (hx : x ∈ κ) (hy : y ∈ κ) : x ∪ y ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hx) (isOrdinal_aleph2In.mem hy)
      with h | rfl | h
    · rw [show x ∪ y = y from ZFSet.ext fun _ ↦ ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim
        (fun hx' ↦ (isOrdinal_aleph2In.mem hy).mem_trans hx' h) id,
        fun hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩]; exact hy
    · rw [show x ∪ x = x from ZFSet.ext fun _ ↦ by simp [ZFSet.mem_union]]; exact hx
    · rw [show x ∪ y = x from ZFSet.ext fun _ ↦ ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim id
        (fun hy' ↦ (isOrdinal_aleph2In.mem hx).mem_trans hy' h),
        fun hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩]; exact hx
  let i_star := i₀ ∪ i_r; have hi_star := hord_u hi₀ hi_rκ
  have hi_star_δ := sd.toSource.index hg hi_star
  let hH_star := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
  have hsub_l (x y : ZFSet.{u}) : x ⊆ x ∪ y := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hsub_r (x y : ZFSet.{u}) : y ⊆ x ∪ y := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hτ_Wstar : τ_T ∈ (L₁.world hH_star).carrier :=
    (L₁.cut hi₀δ hi_star_δ (hsub_l i₀ i_r)).extension _ (by
      rwa [(Set.ext fun _ ↦ by simp only [mem_part]; exact ⟨fun ⟨a, _, c⟩ ↦ ⟨a, c⟩,
        fun ⟨a, c⟩ ↦ ⟨a, (L₁.cut hi₀δ hi_star_δ (hsub_l i₀ i_r)).sub a, c⟩⟩ :
        part (L₁.hor hi₀δ) (part (L₁.hor hi_star_δ) H_κ) = part (L₁.hor hi₀δ) H_κ)])
  have hr₀_star : r₀ ∈ (L₁.order hH_star).P := by
    have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_rκ hi_star (hsub_r i₀ i_r)
    rw [L₁.old_eq hH_κ hi_star_δ _] at h
    have hh : ∀ {a b : ZFSet.{u}} (hi : a = b) (h₁ : a ∈ L₁.δ) (h₂ : b ∈ L₁.δ)
        (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ)
        (h₁s : i_r ⊆ a) (h₂s : i_r ⊆ b),
        (L₁.old g₁ (sd.toSource.index hg hi_rκ) h₁s).P =
        (L₁.old g₂ (sd.toSource.index hg hi_rκ) h₂s).P := by intro _ _ hi _ _ _ _ _ _; subst hi; rfl
    exact h (hh (sd.toSource.second hg) hκδ_N hκδ hH_κ_N hH_κ _ _ ▸ hr₀_ir)
  have hτ_Nstar : IsName (L₁.order hH_star).P τ_T :=
    isName_mono (by have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi₀ hi_star (hsub_l i₀ i_r)
                    rw [L₁.old_eq hH_κ hi₀δ _, L₁.old_eq hH_κ hi_star_δ _] at h; exact h) hτ_N₀
  have ⟨η_T, hηT_N1, hηT_ns, hηT_vs⟩ := hτ_Wstar
  obtain ⟨η_r₀, hηr_N1, hηr_ns, hηr_vs⟩ := TransitiveModel.trans (L₁.order hH_star).P_mem hr₀_star
  obtain ⟨ρ_T, hρT_M, hρT_N, hρT_v⟩ := hηT_N1; obtain ⟨ρ_r₀, hρr_M, hρr_N, hρr_v⟩ := hηr_N1
  have hηT_nκ := (CaptureStages.lift
    (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)) hηT_ns (G := H_κ)).1
  have hηr_nκ := (CaptureStages.lift
    (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)) hηr_ns (G := H_κ)).1
  have hηT_vκ := (val_cut_eq (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
    hηT_ns).trans hηT_vs
  have hηr_vκ := (val_cut_eq (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
    hηr_ns).trans hηr_vs
  obtain ⟨p₀, hp₀_Hκ, hF_unb⟩ := exists_hor_forcing_unbounded sd hg hH_κ ⟨ρ_r₀, hρr_M, hρr_N, hρr_v⟩
    ⟨ρ_T, hρT_M, hρT_N, hρT_v⟩ hηr_nκ hηT_nκ hηr_vκ hηT_vκ hτ_Nκ hFr₀
  obtain ⟨i_p, hi_p, hp₀_ip⟩ := exists_hor_cut_below (sd.chainAt hg)
    ((sd.chain hg).choose_spec.1.trans (sd.toSource.second hg).symm) (by
      rw [show (sd.chainAt hg).horPoset (ZFSet.mem_insert (sd.chainAt hg).κ (sd.chainAt hg).κ) =
          L₁.hor hκδ by change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _
                        congr 1; exact (sd.chain hg).choose_spec.1]
      exact hH_κ.subset hp₀_Hκ)
  have hi_pκ : i_p ∈ κ := by
    change i_p ∈ aleph2In M.carrier; rw [← (sd.chain hg).choose_spec.1]; exact hi_p
  let i₁ := i_star ∪ i_p; have hi₁κ := hord_u hi_star hi_pκ
  have hi₁δ := sd.toSource.index hg hi₁κ
  have hP_s_1 : (L₁.order hH_star).P ⊆ (L₁.order
      ((L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ)).P := by
    have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_star hi₁κ (hsub_l i_star i_p)
    rw [L₁.old_eq hH_κ hi_star_δ _, L₁.old_eq hH_κ hi₁δ _] at h; exact h
  have hp₀_i₁ := (L₁.cut (sd.toSource.index hg hi_pκ) hi₁δ (hsub_r i_star i_p)).sub hp₀_ip
  have hpart_s_1 : part (L₁.hor hi_star_δ) (part (L₁.hor hi₁δ) H_κ) =
      part (L₁.hor hi_star_δ) H_κ := Set.ext fun _ ↦ by
    simp only [mem_part]; exact ⟨fun ⟨a, _, c⟩ ↦ ⟨a, c⟩,
      fun ⟨a, c⟩ ↦ ⟨a, (L₁.cut hi_star_δ hi₁δ (hsub_l i_star i_p)).sub a, c⟩⟩
  obtain ⟨ρ_p₀, hρp_M, hρp_N, hρp_v⟩ :=
    (TransitiveModel.trans (L₁.hor hi₁δ).P_mem hp₀_i₁ : p₀ ∈ N₁.carrier)
  exact ⟨i_star, hi_star, i₁, hi₁κ, hsub_l i_star i_p, τ_T, r₀, p₀, η_T, η_r₀, ρ_T, ρ_r₀, ρ_p₀,
    hτ_Wstar, hτ_Nstar, isName_mono hP_s_1 hτ_Nstar, hτVal, hr₀_star, hP_s_1 hr₀_star, hr₀_Jκ,
    hp₀_i₁, hp₀_Hκ, ⟨ρ_T, hρT_M, hρT_N, hρT_v⟩,
    (CaptureStages.lift (L₁.cut hi_star_δ hi₁δ (hsub_l i_star i_p)) hηT_ns
      (G := part (L₁.hor hi₁δ) H_κ)).1,
    (val_cut_eq (L₁.cut hi_star_δ hi₁δ (hsub_l i_star i_p)) hηT_ns).trans
      ((congrArg (fun S ↦ val S η_T) hpart_s_1).trans hηT_vs), hηT_nκ, hηT_vκ,
    ⟨ρ_r₀, hρr_M, hρr_N, hρr_v⟩,
    (CaptureStages.lift (L₁.cut hi_star_δ hi₁δ (hsub_l i_star i_p)) hηr_ns
      (G := part (L₁.hor hi₁δ) H_κ)).1,
    (val_cut_eq (L₁.cut hi_star_δ hi₁δ (hsub_l i_star i_p)) hηr_ns).trans
      ((congrArg (fun S ↦ val S η_r₀) hpart_s_1).trans hηr_vs), hηr_nκ, hηr_vκ,
    hρT_M, hρT_N, hρT_v, hρr_M, hρr_N, hρr_v, hρp_M, hρp_N, hρp_v, hF_unb⟩

/-- Helper: push `A₁` into quotient tail `Q_a`, extract uncountable antichain `B ⊆ T`, commute
past `J_a`, and extend to `(H_κ', J_κ')` over `N₂`. -/
private theorem push_commute_and_extend {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {a F C T A₁ : ZFSet.{u}}
    (haκ : a ∈ aleph2In M.carrier) (hsame : sd.toSource.Same hg hg' a)
    (hdisc : sd.toSource.Discrete hg hg' haκ F C) {H_a J_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.index hg haκ)) H_a)
    (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    (h1_Ua : aleph1In (((sd.toSource.layout hg).world hH_a).extend
      ((sd.toSource.layout hg).order hH_a) hJ_a).carrier = aleph1In M.carrier)
    (hTUa : T ∈ (((sd.toSource.layout hg).world hH_a).extend
      ((sd.toSource.layout hg).order hH_a) hJ_a).carrier)
    (hT_Ua : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_a).extend
      ((sd.toSource.layout hg).order hH_a) hJ_a).carrier T)
    (hA₁U : A₁ ∈ (((sd.toSource.layout hg).world hH_a).extend
      ((sd.toSource.layout hg).order hH_a) hJ_a).carrier)
    (hA₁pair : IsPairAntichain
      (later (W := (((sd.toSource.layout hg).world hH_a).extend
        ((sd.toSource.layout hg).order hH_a) hJ_a).carrier)
        ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)) T A₁)
    (hA₁unc : ¬ IsCountableIn (((sd.toSource.layout hg).world hH_a).extend
      ((sd.toSource.layout hg).order hH_a) hJ_a).carrier (dom A₁))
    (hA₁sub : ∀ x ∈ T, ∀ t ∈ (later (W := (((sd.toSource.layout hg).world hH_a).extend
        ((sd.toSource.layout hg).order hH_a) hJ_a).carrier)
      ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)).P,
      ZFSet.pair x t ∈ A₁ → apply F t ⊆ C) :
    ∃ (H_κ' : Set ZFSet.{u}) (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor
        (sd.toSource.last hg')) H_κ')
      (J_κ' : Set ZFSet.{u}) (hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ'),
      part ((sd.toSource.layout hg').hor (sd.toSource.index hg' haκ)) H_κ' = H_a ∧
      part ((sd.toSource.layout hg').old hH_κ' (sd.toSource.index hg' haκ)
        (isOrdinal_aleph2In.subset_of_mem haκ)) J_κ' = J_a ∧
      ∃ B ∈ (((sd.toSource.layout hg').world hH_κ').extend
        ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier,
        B ⊆ T ∧ (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧
        ¬ IsCountableIn (((sd.toSource.layout hg').world hH_κ').extend
          ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier B := by
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ' := sd.toSource.last hg'; let haδ := sd.toSource.index hg haκ
  let haδ' := sd.toSource.index hg' haκ; let ha_sub := isOrdinal_aleph2In.subset_of_mem haκ
  let U_a := (L₁.world hH_a).extend (L₁.order hH_a) hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  have hhor_a_rec := (hsame.records a subset_rfl haδ haδ').1
  have hH_a' : IsGeneric (L₂.hor haδ') H_a := cast_generic_of_record hsame.world hhor_a_rec hH_a
  obtain ⟨gf, hgfW', hgf_mem, hgf_refl⟩ := hdisc H_a hH_a'
  let Q_a := quotient (L₂.cut haδ' hκδ' ha_sub) hH_a'
  have hW_a_eq := (world_eq_of_hor_eq (ctm_ext hsame.world) haδ haδ' hhor_a_rec hH_a hH_a').symm
  have hsub_WU : (L₂.world hH_a').carrier ⊆ U_a.carrier := fun _ hx ↦
    subset_genericExtension (L₁.order hH_a) hJ_a.one_mem (hW_a_eq ▸ hx)
  obtain ⟨A', hA'U, hA'pair, hA'unc⟩ := push_pair_antichain (U := U_a) (P := P_a)
    (Q := later (W := U_a.carrier) Q_a hsub_WU) hTUa hA₁U (hsub_WU hgfW') hA₁pair hA₁unc hA₁sub
    (fun t ht hs ↦ hgf_mem t ht hs) (fun t ht hs u hu hsu hc ↦ hgf_refl t ht hs u hu hsu hc)
  obtain ⟨X₂, hX₂⟩ := sd.guided hg'
  have hPa'_ccc : HasCCC U_a.carrier (later (W := U_a.carrier) (L₂.patternsAt hH_a') hsub_WU) := by
    have hrec := (hsame.records a subset_rfl haδ haδ').2
    have hP := (ZFSet.pair_inj.mp hrec).1
    have hl := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hrec).2).1
    intro A hAU hA; exact (hX₁.preserved haδ).keeps hH_a _ hJ_a A hAU
      ⟨hP.symm ▸ hA.1, fun x hx y hy hne ⟨w, hw, h1, h2⟩ ↦ hA.2 x hx y hy hne
        ⟨w, hP ▸ hw, show ZFSet.pair w x ∈ (L₂.patternsAt hH_a').le from hl ▸ h1,
          show ZFSet.pair w y ∈ (L₂.patternsAt hH_a').le from hl ▸ h2⟩⟩
  have hQ_ccc := hasCCC_fst_of_prod
    (hX₂.controls haδ' hκδ' ha_sub hH_a' U_a.carrier hsub_WU hPa'_ccc)
  obtain ⟨H_t, hH_t, B, hBUt, hBT, hBanti, hBunc_t⟩ := exists_tail_uncountable_antichain U_a
    (later (W := U_a.carrier) Q_a hsub_WU) hQ_ccc hT_Ua hTUa hA'U hA'pair hA'unc
  obtain ⟨hH_t_W, hcomm⟩ := prod_generic_comm (L₁.world hH_a) (L₁.order hH_a)
    (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hJ_a
    (later (W := U_a.carrier) Q_a hsub_WU) rfl rfl rfl hH_t
  have hcastG : ∀ {Na Nb : CTM.{u}} (hN : Na.carrier = Nb.carrier)
      {P₁ : ForcingPoset Na.carrier} {P₂ : ForcingPoset Nb.carrier}
      (hr : record P₁ = record P₂) {H : Set ZFSet.{u}}, IsGeneric P₁ H → IsGeneric P₂ H := by
    rintro ⟨_, _⟩ ⟨_, _⟩ hN _ _ hr _ hG; dsimp only at hN; subst hN; exact record_inj hr ▸ hG
  have hcastLater : ∀ {Va Vb : Set ZFSet.{u}} [TransitiveModel Va] [TransitiveModel Vb]
      (hN : Va = Vb) (Q : ForcingPoset Va) (hs : Va ⊆ Vb) {H : Set ZFSet.{u}},
      IsGeneric (later Q hs) H → IsGeneric Q H := by
    intro Va Vb _ _ hN Q hs H hG; subst hN; cases Q; exact hG
  have hH_t_W' : IsGeneric Q_a H_t := hcastLater hW_a_eq Q_a hW_a_eq.subset hH_t_W
  obtain ⟨hH_κ', hH_part_eq⟩ := generic_of_quotient_generic (L₂.cut haδ' hκδ' ha_sub) hH_a' hH_t_W'
  have hQ_ext_eq :=
    quotient_extension_eq (L₂.cut haδ' hκδ' ha_sub) hH_a' hH_t_W' hH_κ' hH_part_eq
  have hceLater : ∀ {Va Vb : Set ZFSet.{u}} [TransitiveModel Va] [TransitiveModel Vb]
      (hN : Va = Vb) (Q : ForcingPoset Va) (hs : Va ⊆ Vb) (H : Set ZFSet.{u}),
      genericExtension Va Q.P H = genericExtension Vb (later Q hs).P H := by
    intro Va Vb _ _ hN Q hs H; subst hN; cases Q; rfl
  have hW_κ'_eq : (L₂.world hH_κ').carrier =
      ((L₁.world hH_a).extend
        (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hH_t_W).carrier :=
    hQ_ext_eq.trans (hceLater hW_a_eq Q_a hW_a_eq.subset H_t)
  have hord_eq_g : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂) (g₁ : IsGeneric (L₂.hor haδ') S₁)
      (g₂ : IsGeneric (L₂.hor haδ') S₂), record (L₂.order g₁) = record (L₂.order g₂) := by
    intro _ _ he _ _; subst he; rfl
  have hord_old_a_rec : record (L₁.order hH_a) = record (L₂.old hH_κ' haδ' ha_sub) :=
    (order_eq_of_same sd.toSource hg hg' hsame (sd.recipe_eq hg) (sd.recipe_eq hg') subset_rfl
      haδ haδ' hH_a hH_a').trans
      ((hord_eq_g hH_part_eq.symm hH_a' ((L₂.cut haδ' hκδ' ha_sub).generic hH_κ')).trans
        (congrArg record (L₂.old_eq hH_κ' haδ' ha_sub)).symm)
  obtain ⟨hJ_old, hU_comm⟩ := hcomm
    (later (W := ((L₁.world hH_a).extend
      (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hH_t_W).carrier)
      (L₁.order hH_a) (subset_genericExtension _ hH_t_W.one_mem)) rfl rfl rfl
  have hord_cut_a' := cut_old_at_kappa L₂ limit_aleph2In hκδ' hH_κ' haκ
  have hJ_old' : IsGeneric (L₂.old hH_κ' haδ' ha_sub) J_a :=
    hcastG (Na := (L₁.world hH_a).extend
        (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hH_t_W)
      (Nb := L₂.world hH_κ') hW_κ'_eq.symm
      (P₁ := later (W := ((L₁.world hH_a).extend
        (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hH_t_W).carrier)
        (L₁.order hH_a) (subset_genericExtension _ hH_t_W.one_mem))
      (P₂ := L₂.old hH_κ' haδ' ha_sub)
      (by have : ∀ {Va Vb : Set ZFSet.{u}} [TransitiveModel Va] [TransitiveModel Vb]
            (P : ForcingPoset Va) (hs : Va ⊆ Vb), record (later P hs) = record P := by
            intro _ _ _ _ P _; cases P; rfl
          exact (this (L₁.order hH_a) _).trans hord_old_a_rec) hJ_old
  obtain ⟨J_κ', hJ_κ', hJ_part_eq⟩ := exists_generic_extending_cut (L₂.world hH_κ') hord_cut_a'
    hJ_old'
  have hsub_Ut_Uκ' : (U_a.extend (later (W := U_a.carrier) Q_a hsub_WU) hH_t).carrier ⊆
      ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier := fun x hx ↦ by
    obtain ⟨σ, hσ, hσN, rfl⟩ := hU_comm ▸ hx
    exact hord_cut_a'.extension J_κ' ⟨σ, hW_κ'_eq.symm ▸ hσ,
      (ZFSet.pair_inj.mp hord_old_a_rec).1 ▸ hσN, by rw [hJ_part_eq]⟩
  refine ⟨H_t, hH_κ', J_κ', hJ_κ', hH_part_eq, hJ_part_eq, B, hsub_Ut_Uκ' hBUt, hBT, hBanti,
    fun hcnt ↦ ?_⟩
  have h1_t := (ccc_preserves_aleph1 _ hQ_ccc hH_t).trans h1_Ua
  have h1_k' := (omegaCovers_of_noNew_aleph2CC _ _
    (noNew_of_quiet ((hX₂.preserved hκδ').quiet hH_κ'))
    (layout_order_aleph2CC sd hg' hX₂ hκδ' (by rw [sd.toSource.second hg']) hH_κ')
    hJ_κ').aleph1.trans
    ((ccc_preserves_aleph1 _ ((sd.chainAt hg').hor_ccc hκδ') hH_κ').trans (sd.toSource.first hg'))
  have hB_inj : HasInjectionIn ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier
      (aleph1In ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier) B := by
    rw [h1_k', ← h1_t]
    exact HasInjectionIn.in_larger_model
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hBUt omega_mem hBunc_t) hsub_Ut_Uκ'
  exact not_hasInjectionIn_cardSuccIn omega_mem
    (hasInjectionIn_trans aleph1In_mem (hsub_Ut_Uκ' hBUt) omega_mem hB_inj hcnt)

/-- Helper: lift `L₁.code κ`, `L₁.code i`, and `L₁.previousNames i` across `b₁` below `a`. -/
private theorem bridge_codes_at_a {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {θ K₁ α a : ZFSet.{u}} {φ₁ φ₂ : ZFFormula}
    (hφ₁ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) →
      (Realize V φ₁ ρ ↔ IsAtCut markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hφ₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) →
      (Realize V φ₂ ρ ↔ IsPackTable markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hN_eq : M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg =
      M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg')
    (b₁ : PaneBridge
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ K₁)
    (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) (hαK₁ : α ∈ K₁) (hmapα : b₁.map α = α)
    (hθN : HThetaSize
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ)
    (hVαH : vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α ∈
      HThetaSpace (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ)
    (hEA : (sd.toSource.layout hg).E ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hTA : (sd.toSource.layout hg).T ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hκA : aleph2In M.carrier ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hcodeκA : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hcodeA : ∀ i ∈ aleph2In M.carrier, (sd.toSource.layout hg).code i ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hprevA : ∀ i ∈ aleph2In M.carrier, (sd.toSource.layout hg).previousNames i ∈ vStageIn
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α)
    (hrefl₁ : ∀ ρ : ℕ → ZFSet.{u},
      (∀ k, ρ k ∈ vStageIn
        (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α) →
      (Realize (vStageIn
        (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α) φ₁ ρ ↔
        Realize
          (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier φ₁ ρ))
    (hrefl₂ : ∀ ρ : ℕ → ZFSet.{u},
      (∀ k, ρ k ∈ vStageIn
        (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α) →
      (Realize (vStageIn
        (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier α) φ₂ ρ ↔
        Realize
          (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier φ₂ ρ))
    (hEK₁ : (sd.toSource.layout hg).E ∈ K₁) (hTK₁ : (sd.toSource.layout hg).T ∈ K₁)
    (hκK₁ : aleph2In M.carrier ∈ K₁) (hmapκ : b₁.map (aleph2In M.carrier) = aleph2In M.carrier)
    (hmapE : b₁.map (sd.toSource.layout hg).E = (sd.toSource.layout hg').E)
    (hmapT : b₁.map (sd.toSource.layout hg).T = (sd.toSource.layout hg').T)
    (haκ : a ∈ aleph2In M.carrier) :
    let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
    let κ := aleph2In M.carrier
    (L₁.code κ ∈ K₁ ∧ b₁.map (L₁.code κ) = L₂.code κ) ∧
    (∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i) ∧
    (∀ i ∈ a, i ∈ K₁ → L₁.previousNames i ∈ K₁ ∧
      b₁.map (L₁.previousNames i) = L₂.previousNames i) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let N₁ := M.extend R hg; let L₁ := sd.toSource.layout hg; let κ := aleph2In M.carrier
  have haux : ∀ {Nb : CTM.{u}} (hN : N₁ = Nb) (Lb : Layout Nb) (hr : L₁.recipe = Lb.recipe)
      (hmE : b₁.map L₁.E = Lb.E) (hmT : b₁.map L₁.T = Lb.T),
      (L₁.code κ ∈ K₁ ∧ b₁.map (L₁.code κ) = Lb.code κ) ∧
      (∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = Lb.code i) ∧
      (∀ i ∈ a, i ∈ K₁ → L₁.previousNames i ∈ K₁ ∧
        b₁.map (L₁.previousNames i) = Lb.previousNames i) := by
    intro Nb hN Lb hr hmE hmT; subst hN
    let : TransitiveModel (genericExtension M.carrier R.P G) := N₁.model
    let : TransitiveModel N₁.carrier := N₁.model
    obtain ⟨hVαK₁, hmVα⟩ := bridge_fixes_vStageIn b₁ hαK₁ hαO hmapα hVαH
    have hαN := subset_genericExtension _ hg.one_mem hαM
    have haA : a ∈ vStageIn N₁.carrier α := (mem_vStageIn_iff hαN hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN) hκA) haκ,
        lt_trans (ZFSet.rank_lt_of_mem haκ) ((mem_vStageIn_iff hαN hαO).mp hκA).2⟩
    have hκN : κ ∈ N₁.carrier := by
      change aleph2In M.carrier ∈ N₁.carrier
      rw [← sd.toSource.second hg]; exact aleph2In_mem
    have hρ₁ (ρ : ℕ → ZFSet.{u}) (hρ : ∀ k, ρ k ∈ N₁.carrier) :
        Realize N₁.carrier φ₁ ρ ↔ IsAtCut L₁.recipe N₁.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
      rw [sd.recipe_eq hg]; exact hφ₁ N₁.carrier ρ hρ
    have hρ₂ (ρ : ℕ → ZFSet.{u}) (hρ : ∀ k, ρ k ∈ N₁.carrier) :
        Realize N₁.carrier φ₂ ρ ↔ IsPackTable L₁.recipe N₁.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
      rw [sd.recipe_eq hg]; exact hφ₂ N₁.carrier ρ hρ
    exact ⟨bridge_mem_and_map_of_reflect b₁ hρ₁ hαN hαO hVαK₁ hmVα hrefl₁ hEK₁ hTK₁ hκK₁
        hmE hmT hmapκ hEA hTA hκA hcodeκA (hθN.down hVαH hcodeκA)
        ((isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hκN).mpr rfl)
        (fun _ _ hz ↦ (isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hκN).mp hz)
        (fun _ _ hz ↦ (isAtCut_iff Lb.recipe Lb.horizontal Lb.patterns hκN).mp (hr ▸ hz)),
      bridge_maps_code_and_prev hr b₁ hρ₁ hρ₂ hαN hαO hVαK₁ hmVα hrefl₁ hrefl₂
        hEK₁ hTK₁ hmE hmT hEA hTA haA
        (fun i hi ↦ hcodeA i (isOrdinal_aleph2In.mem_trans hi haκ))
        (fun i hi ↦ hθN.down hVαH (hcodeA i (isOrdinal_aleph2In.mem_trans hi haκ)))
        (fun i hi ↦ hprevA i (isOrdinal_aleph2In.mem_trans hi haκ))
        (fun i hi ↦ hθN.down hVαH (hprevA i (isOrdinal_aleph2In.mem_trans hi haκ)))
        ((sd.toSource.second hg).symm ▸ haκ)⟩
  exact haux hN_eq (sd.toSource.layout hg') ((sd.recipe_eq hg).trans (sd.recipe_eq hg').symm)
    hmapE hmapT

/-- Helper: evaluate `hF_psi₂` in `U_κ'` to contradict the uncountable antichain `B ⊆ T`. -/
private theorem final_eval_refute {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {θ K₀ : ZFSet.{u}} (hPane : Pane M.carrier θ K₀)
    {H_κ : Set ZFSet.{u}}
    (_hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {H_κ' : Set ZFSet.{u}}
    (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H_κ')
    {J_κ' : Set ZFSet.{u}} (hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ')
    (hθN' : HThetaSize
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg').carrier θ)
    (hhor_κ'_fits : Fits ((sd.toSource.layout hg').hor (sd.toSource.last hg')) θ)
    (hWκ'_ok : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H),
      let W := (sd.toSource.layout hg').world hH
      HThetaSize W.carrier θ ∧ Fits ((sd.toSource.layout hg').order hH) θ ∧
      ∀ (J : Set ZFSet.{u}) (hJ : IsGeneric ((sd.toSource.layout hg').order hH) J),
        have U := W.extend ((sd.toSource.layout hg').order hH) hJ
        HThetaSize U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
        powersetIn U.carrier ((binPairs U.carrier).prod ZFSet.omega) ∈ HThetaSpace U.carrier θ)
    {i₁ p₀ η_r₀ η_T T B : ZFSet.{u}} (hi₁κ : i₁ ∈ aleph2In M.carrier)
    (hp₀_i₁ : p₀ ∈ ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)).P)
    (hp₀_Hκ : p₀ ∈ H_κ)
    (hH_i₁_eq : part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ =
      part ((sd.toSource.layout hg').hor (sd.toSource.index hg' hi₁κ)) H_κ')
    (b₁_raw : PaneBridge
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg').carrier θ
      (genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G))
    (hcc₀K₀ : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈ K₀)
    (hcc₁K₀ : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈ K₀)
    (hcc₂K₀ : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈ K₀)
    (hcode_κ_H' : (sd.toSource.layout hg').code (aleph2In M.carrier) ∈
      HThetaSpace
        (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg').carrier θ)
    (hηr_K₁ : η_r₀ ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hηT_K₁ : η_T ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hηr_name' : IsName ((sd.toSource.layout hg').hor (sd.toSource.last hg')).P (b₁_raw.map η_r₀))
    (hηT_name' : IsName ((sd.toSource.layout hg').hor (sd.toSource.last hg')).P (b₁_raw.map η_T))
    (hF_psi₂ : ForcesInHTheta ((sd.toSource.layout hg').hor (sd.toSource.last hg')) θ
      exists_psiHor.{u}.choose p₀
      (envOfList [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
        (sd.toSource.layout hg').code (aleph2In M.carrier),
        b₁_raw.map η_r₀, b₁_raw.map η_T]))
    (hτ'_O_κ' : IsName ((sd.toSource.layout hg').order hH_κ').P (val H_κ' (b₁_raw.map η_T)))
    (hT_eval' : val J_κ' (val H_κ' (b₁_raw.map η_T)) = T)
    (hr₀'_J' : val H_κ' (b₁_raw.map η_r₀) ∈ J_κ')
    (hBU' : B ∈ (((sd.toSource.layout hg').world hH_κ').extend
      ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier)
    (hBT : B ⊆ T) (hBanti : ∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t)
    (hBunc' : ¬ IsCountableIn (((sd.toSource.layout hg').world hH_κ').extend
      ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier B)
    (hT_sub_bp' : T ⊆ binPairs (((sd.toSource.layout hg').world hH_κ').extend
      ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier) : False := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let L₂ := sd.toSource.layout hg'; let hκδ' := sd.toSource.last hg'
  let κ := aleph2In M.carrier
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀; let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  obtain ⟨hθW', hO'_fits, hU'_ok⟩ := hWκ'_ok H_κ' hH_κ'
  obtain ⟨hθU', hPT', hPf'⟩ := hU'_ok J_κ' hJ_κ'
  have hQ₂_top : (L₂.hor hκδ').one = ∅ := (sd.chainAt hg').hor_top hκδ'
  have hO'_top : (L₂.order hH_κ').one = ∅ := (L₂.live hH_κ').top
  have h1H' : (∅ : ZFSet.{u}) ∈ H_κ' := hQ₂_top ▸ hH_κ'.one_mem
  have h1J' : (∅ : ZFSet.{u}) ∈ J_κ' := hO'_top ▸ hJ_κ'.one_mem
  obtain ⟨X₂, hX₂⟩ := sd.guided hg'
  have h1U' := (omegaCovers_of_noNew_aleph2CC _ _
    (noNew_of_quiet ((hX₂.preserved hκδ').quiet hH_κ'))
    (layout_order_aleph2CC sd hg' hX₂ hκδ' (by rw [sd.toSource.second hg']) hH_κ')
    hJ_κ').aleph1.trans
    ((ccc_preserves_aleph1 _ ((sd.chainAt hg').hor_ccc hκδ') hH_κ').trans (sd.toSource.first hg'))
  have hspN' {x : ZFSet.{u}} (hx : x ∈ K₀) : x ∈ HThetaSpace (M.extend R hg').carrier θ := by
    obtain ⟨hxM, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hPane.mem hPane.regular.1).mp (hPane.member hx)
    exact (mem_heredCardLtIn hθN'.mem hθN'.regular.1).mpr
      ⟨subset_genericExtension _ hg'.one_mem hxM, μ, hμθ,
        HasInjectionIn.in_larger_model hμi (subset_genericExtension _ hg'.one_mem)⟩
  have hρ_H' (i : ℕ) : envOfList [cc₀, cc₁, cc₂, L₂.code κ, b₁_raw.map η_r₀, b₁_raw.map η_T] i ∈
      HThetaSpace (M.extend R hg').carrier θ := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hspN' hcc₀K₀, hspN' hcc₁K₀, hspN' hcc₂K₀, hcode_κ_H',
      b₁_raw.image hηr_K₁, b₁_raw.image hηT_K₁,
      hθN'.down (ordinal_mem_heredCardLtIn hθN'.mem hθN'.regular.1 hθN'.omega) ZFSet.omega_zero]
  have hρ_n' (i : ℕ) : IsName (L₂.hor hκδ').P
      (envOfList [cc₀, cc₁, cc₂, L₂.code κ, b₁_raw.map η_r₀, b₁_raw.map η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ (L₂.hor hκδ').P := hQ₂_top ▸ (L₂.hor hκδ').one_mem_P
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, (L₂.name hκδ').isName,
      hηr_name', hηT_name', isName_empty _]
  have hRW' := (truth_lemma_heredCardLtIn (M.extend R hg') (L₂.hor hκδ') hθN'.mem hθN'.regular
    hθN'.omega hhor_κ'_fits.power hH_κ' exists_psiHor.{u}.choose hρ_H' hρ_n').mpr
    ⟨p₀, ((Set.ext_iff.mp hH_i₁_eq p₀).mp ⟨hp₀_i₁, hp₀_Hκ⟩).2, hF_psi₂⟩
  rw [show val H_κ' ∘ envOfList [cc₀, cc₁, cc₂, L₂.code κ, b₁_raw.map η_r₀, b₁_raw.map η_T] =
      envOfList [c₀, c₁, c₂, record (L₂.order hH_κ'), val H_κ' (b₁_raw.map η_r₀),
        val H_κ' (b₁_raw.map η_T)] from funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [val_check h1H' _, val_check h1H' _, val_check h1H' _, (L₂.live hH_κ').code, rfl, rfl,
      val_empty H_κ']] at hRW'
  have hvs {τ : ZFSet.{u}} (hτH : τ ∈ HThetaSpace (M.extend R hg').carrier θ)
      (hτN : IsName (L₂.hor hκδ').P τ) :=
    val_mem_heredCardLtIn (M.extend R hg') (L₂.hor hκδ') hθN'.mem hθN'.regular hθN'.omega
      hhor_κ'_fits.points hH_κ' hτH hτN
  have hFO' := (exists_psiHor.{u}.choose_spec hθW' (L₂.order hH_κ') (val H_κ' (b₁_raw.map η_r₀))
    c₀ c₁ c₂ (val H_κ' (b₁_raw.map η_T)) hO'_fits (hvs (hρ_H' 4) (hρ_n' 4))
    (val_check h1H' c₀ ▸ hvs (hρ_H' 0) (hρ_n' 0))
    (val_check h1H' c₁ ▸ hvs (hρ_H' 1) (hρ_n' 1))
    (val_check h1H' c₂ ▸ hvs (hρ_H' 2) (hρ_n' 2)) (hvs (hρ_H' 5) (hρ_n' 5))).mp hRW'
  have hRU' := (truth_lemma_heredCardLtIn (L₂.world hH_κ') (L₂.order hH_κ') hθW'.mem hθW'.regular
    hθW'.omega hO'_fits.power hJ_κ' phiTree.{u}
    (fun i ↦ by rcases i with _ | _ | _ | _ | _
                exacts [val_check h1H' c₀ ▸ hvs (hρ_H' 0) (hρ_n' 0),
                  val_check h1H' c₁ ▸ hvs (hρ_H' 1) (hρ_n' 1),
                  val_check h1H' c₂ ▸ hvs (hρ_H' 2) (hρ_n' 2), hvs (hρ_H' 5) (hρ_n' 5),
                  hθW'.down (ordinal_mem_heredCardLtIn hθW'.mem hθW'.regular.1 hθW'.omega)
                    ZFSet.omega_zero])
    (fun i ↦ by have h1 : (∅ : ZFSet.{u}) ∈ (L₂.order hH_κ').P :=
                  hO'_top ▸ (L₂.order hH_κ').one_mem_P
                rcases i with _ | _ | _ | _ | _
                exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, hτ'_O_κ',
                  isName_empty _])).mpr ⟨val H_κ' (b₁_raw.map η_r₀), hr₀'_J', hFO'⟩
  rw [show val J_κ' ∘ envOfList [c₀, c₁, c₂, val H_κ' (b₁_raw.map η_T)] =
      envOfList [ZFSet.omega.{u}, aleph1In ((L₂.world hH_κ').extend _ hJ_κ').carrier,
        zfNat.{u} 2, T] from funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _
    · exact val_check h1J' _
    · change val J_κ' c₁ = _; rw [val_check h1J', h1U']; rfl
    · exact val_check h1J' _
    · exact hT_eval'
    · exact val_empty J_κ'] at hRU'
  have hT_bst' := (realize_phiTree_space_iff hθU'
    (by rw [h1U', ← sd.toSource.first hg']; exact hθN'.large)
    hPT' hPf' (hT_eval' ▸ val_mem_heredCardLtIn (L₂.world hH_κ') (L₂.order hH_κ')
      hθW'.mem hθW'.regular hθW'.omega hO'_fits.points hJ_κ' (hvs (hρ_H' 5) (hρ_n' 5)) hτ'_O_κ')
    hT_sub_bp').mp hRU'
  exact hBunc' (hT_bst'.2.2.2.2.2 B hBU' hBT hBanti)

/-- Helper: run `equiv_of_same_at_cut` at a cut `i₁ < a` below `a`. -/
private theorem equiv_bridge_at_cut {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {θ K₀ a i₁ : ZFSet.{u}} (hPane : Pane M.carrier θ K₀)
    (haκ : a ∈ aleph2In M.carrier) (hi₁κ : i₁ ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a)
    (hsame : sd.toSource.Same hg hg' a)
    (hN_eq : M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg =
      M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg')
    {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    (hθN : HThetaSize
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
      let W := (sd.toSource.layout hg).world hH
      HThetaSize W.carrier θ ∧ Fits ((sd.toSource.layout hg).order hH) θ ∧
      ∀ (J : Set ZFSet.{u}) (hJ : IsGeneric ((sd.toSource.layout hg).order hH) J),
        have U := W.extend ((sd.toSource.layout hg).order hH) hJ
        HThetaSize U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
        powersetIn U.carrier ((binPairs U.carrier).prod ZFSet.omega) ∈ HThetaSpace U.carrier θ)
    (hH_i₁_gen₂ : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.index hg' hi₁κ))
      (part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ))
    (b₁ : PaneBridge
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ
      (genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G))
    (hEK₁ : (sd.toSource.layout hg).E ∈
      genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hTK₁ : (sd.toSource.layout hg).T ∈
      genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hi₁K₁ : i₁ ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hmapE : b₁.map (sd.toSource.layout hg).E = (sd.toSource.layout hg').E)
    (hmapT : b₁.map (sd.toSource.layout hg).T = (sd.toSource.layout hg').T)
    (hprev_c : ∀ i ∈ a, i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G →
      (sd.toSource.layout hg).code i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G ∧
      b₁.map ((sd.toSource.layout hg).code i) = (sd.toSource.layout hg').code i)
    (hprev_p : ∀ i ∈ a, i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G →
      (sd.toSource.layout hg).previousNames i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G ∧
      b₁.map ((sd.toSource.layout hg).previousNames i) = (sd.toSource.layout hg').previousNames i) :
    let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
    let hκδ := sd.toSource.last hg; let hi₁δ := sd.toSource.index hg hi₁κ
    let K₁ := genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G
    let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
    ∃ b_i₁ : PaneBridge (L₁.world hH_i₁).carrier (L₂.world hH_i₁_gen₂).carrier θ
      (genericSubmodel (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ)),
      (∀ τ ∈ K₁, IsName (L₁.hor hi₁δ).P τ →
        b_i₁.map (val (part (L₁.hor hi₁δ) H_κ) τ) =
        val (part (L₁.hor hi₁δ) H_κ) (b₁.map τ)) ∧
      (∀ p ∈ (L₁.order hH_i₁).P,
        p ∈ genericSubmodel (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ) →
        b_i₁.map p ∈ (L₁.order hH_i₁).P ∧
        ∀ J, IsGeneric (L₁.order hH_i₁) J → (p ∈ J ↔ b_i₁.map p ∈ J)) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier; let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hi₁δ := sd.toSource.index hg hi₁κ
  let hi₁δ' := sd.toSource.index hg' hi₁κ; let K₁ := genericSubmodel R K₀ G
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
  have hcut_ok (i : ZFSet.{u}) (hi : i ∈ κ) :=
    cut_fits_and_binPairs sd hg hPane.toHThetaSize hθN hhor_κ_fits hWκ_ok hi
  have hL₂_hor_fits : ∀ i ∈ a, ∀ hi : i ∈ L₂.δ, Fits (L₂.hor hi) θ := fun i hi hi₂ ↦ by
    have hiκ := isOrdinal_aleph2In.mem_trans hi haκ
    have hcast_f : ∀ {Na Nb : CTM.{u}} (hN : Na.carrier = Nb.carrier)
        {P₁ : ForcingPoset Na.carrier} {P₂ : ForcingPoset Nb.carrier},
        record P₁ = record P₂ → Fits P₁ θ → Fits P₂ θ := by
      rintro ⟨_, _⟩ ⟨_, _⟩ hN _ _ hr hF; dsimp only at hN; subst hN; exact record_inj hr ▸ hF
    exact hcast_f hsame.world (hsame.records i ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi)
      (sd.toSource.index hg hiκ) hi₂).1 (hcut_ok i hiκ).1
  have haux : ∀ {Nb : CTM.{u}} (hN : N₁ = Nb) (Lb : Layout Nb)
      (hrec_eq : ∀ i, i ⊆ a → ∀ h₁ : i ∈ L₁.δ, ∀ h₂ : i ∈ Lb.δ,
        record (L₁.hor h₁) = record (Lb.hor h₂) ∧ record (L₁.pat h₁) = record (Lb.pat h₂))
      (hord_same : ∀ i, i ⊆ a → ∀ h₁ : i ∈ L₁.δ, ∀ h₂ : i ∈ Lb.δ,
        ∀ H (g₁ : IsGeneric (L₁.hor h₁) H) (g₂ : IsGeneric (Lb.hor h₂) H),
          record (L₁.order g₁) = record (Lb.order g₂))
      (hhor_cc₂ : ∀ {i} (hi : i ∈ Lb.δ), HasCCC Nb.carrier (Lb.hor hi))
      (hmE : b₁.map L₁.E = Lb.E) (hmT : b₁.map L₁.T = Lb.T)
      (hcp : ∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = Lb.code i)
      (hpp : ∀ i ∈ a, i ∈ K₁ → L₁.previousNames i ∈ K₁ ∧
        b₁.map (L₁.previousNames i) = Lb.previousNames i)
      (hf₂ : ∀ i ∈ a, ∀ hi : i ∈ Lb.δ, Fits (Lb.hor hi) θ)
      (hi₂ : i₁ ∈ Lb.δ) (g₂ : IsGeneric (Lb.hor hi₂) (part (L₁.hor hi₁δ) H_κ)),
      ∃ b_i₁ : PaneBridge (L₁.world hH_i₁).carrier (Lb.world g₂).carrier θ
        (genericSubmodel (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ)),
        (∀ τ ∈ K₁, IsName (L₁.hor hi₁δ).P τ →
          b_i₁.map (val (part (L₁.hor hi₁δ) H_κ) τ) =
          val (part (L₁.hor hi₁δ) H_κ) (b₁.map τ)) ∧
        (∀ p ∈ (L₁.order hH_i₁).P,
          p ∈ genericSubmodel (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ) →
          b_i₁.map p ∈ (L₁.order hH_i₁).P ∧
          ∀ J, IsGeneric (L₁.order hH_i₁) J → (p ∈ J ↔ b_i₁.map p ∈ J)) := by
    intro Nb hN Lb hrec_eq hord_same hhor_cc₂ hmE hmT hcp hpp hf₂ hi₂ g₂; subst hN
    obtain ⟨b_i₁, hv, -, ho⟩ := equiv_of_same_at_cut
      ⟨hX₁, by rw [sd.toSource.second hg]; exact haκ, hrec_eq, sd.recipe_eq hg, hord_same,
        fun hi ↦ (sd.chainAt hg).hor_ccc hi, hhor_cc₂,
        fun i hi h₁ H hH ↦ layout_order_aleph2CC sd hg hX₁ h₁
          (by rw [sd.toSource.second hg]
              exact isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi haκ)) hH,
        fun i hi h₁ p hp ↦ sd.toSource.real hg i (isOrdinal_aleph2In.mem_trans hi haκ) h₁ p hp,
        fun i hi h₁ t ht ↦ sd.toSource.pattern hg i (isOrdinal_aleph2In.mem_trans hi haκ) h₁ t ht,
        b₁, hEK₁, hTK₁, hmE, hmT, hcp, hpp,
        fun i hi _ ↦ (hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).1, hf₂,
        fun i hi _ H hH ↦ ((hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).2 H hH).1,
        fun i hi _ H hH J hJ ↦ ((hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).2 H hH).2 J hJ⟩
      i₁ hi₁a hi₁K₁ hi₁δ hi₂ _ hH_i₁ g₂
    exact ⟨b_i₁, hv, ho⟩
  exact haux hN_eq L₂ (fun i hi h1 h2 ↦ hsame.records i hi h1 h2)
    (fun i hi h1 h2 H g1 g2 ↦ order_eq_of_same sd.toSource hg hg' hsame
      (sd.recipe_eq hg) (sd.recipe_eq hg') hi h1 h2 g1 g2)
    (fun hi ↦ (sd.chainAt hg').hor_ccc hi) hmapE hmapT hprev_c hprev_p hL₂_hor_fits hi₁δ' hH_i₁_gen₂

private theorem part_sub_eq_of_eq {Va Vb : Set ZFSet.{u}} [TransitiveModel Va] [TransitiveModel Vb]
    {P₁ Q₁ : ForcingPoset Va} {P₂ Q₂ : ForcingPoset Vb}
    (h1 : P₁.P ⊆ Q₁.P) (h2 : P₂.P ⊆ Q₂.P) (hP : P₁.P = P₂.P)
    {H₁ H₂ : Set ZFSet.{u}} (hpart : part Q₁ H₁ = part Q₂ H₂) :
    part P₁ H₁ = part P₂ H₂ := Set.ext fun p ↦ by
  simp only [mem_part]
  exact ⟨fun ⟨hp, h⟩ ↦ ⟨hP ▸ hp, ((Set.ext_iff.mp hpart p).mp ⟨h1 hp, h⟩).2⟩,
    fun ⟨hp, h⟩ ↦ ⟨hP.symm ▸ hp, ((Set.ext_iff.mp hpart p).mpr ⟨h2 hp, h⟩).2⟩⟩

private theorem ord_record_congr {N : CTM.{u}} (L : Layout N) {i : ZFSet.{u}} (hi : i ∈ L.δ)
    {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
    (g₁ : IsGeneric (L.hor hi) S₁) (g₂ : IsGeneric (L.hor hi) S₂) :
    record (L.order g₁) = record (L.order g₂) := by
  subst he; rfl

private theorem generic_of_later {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {J : Set ZFSet.{u}}
    (he : P₂ = later P₁ hs) (hG : IsGeneric P₂ J) : IsGeneric P₁ J := by
  subst he; exact CaptureMixed.generic_down _ hG

/-- Helper: run `equiv_of_same_at_cut` at `i₁ < a`, lift across `J_{i₁}` to fix `T`, and return
the transferred tree-name facts in `U_κ'`. -/
private theorem equiv_cut_fixes_tree {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {θ K₀ a i₁ τ_T r₀ η_T η_r₀ T : ZFSet.{u}}
    (hPane : Pane M.carrier θ K₀) (haκ : a ∈ aleph2In M.carrier)
    (hi₁κ : i₁ ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a)
    (hsame : sd.toSource.Same hg hg' a) (hN_eq : M.extend _ hg = M.extend _ hg')
    {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {H_κ' : Set ZFSet.{u}}
    (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H_κ')
    {J_κ' : Set ZFSet.{u}} (hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ')
    (hθN : HThetaSize
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
      let W := (sd.toSource.layout hg).world hH
      HThetaSize W.carrier θ ∧ Fits ((sd.toSource.layout hg).order hH) θ ∧
      ∀ (J : Set ZFSet.{u}) (hJ : IsGeneric ((sd.toSource.layout hg).order hH) J),
        have U := W.extend ((sd.toSource.layout hg).order hH) hJ
        HThetaSize U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
        powersetIn U.carrier ((binPairs U.carrier).prod ZFSet.omega) ∈ HThetaSpace U.carrier θ)
    (hH_i₁_eq : part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ =
      part ((sd.toSource.layout hg').hor (sd.toSource.index hg' hi₁κ)) H_κ')
    (hJ_i₁_eq : part ((sd.toSource.layout hg).old hH_κ (sd.toSource.index hg hi₁κ)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ =
      part ((sd.toSource.layout hg').old hH_κ' (sd.toSource.index hg' hi₁κ)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ')
    (b₁ : PaneBridge
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier
      (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier θ
      (genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G))
    (hEK₁ : (sd.toSource.layout hg).E ∈
      genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hTK₁ : (sd.toSource.layout hg).T ∈
      genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hi₁K₁ : i₁ ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hmapi₁ : b₁.map i₁ = i₁)
    (hmapE : b₁.map (sd.toSource.layout hg).E = (sd.toSource.layout hg').E)
    (hmapT : b₁.map (sd.toSource.layout hg).T = (sd.toSource.layout hg').T)
    (hprev_c : ∀ i ∈ a, i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G →
      (sd.toSource.layout hg).code i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G ∧
      b₁.map ((sd.toSource.layout hg).code i) = (sd.toSource.layout hg').code i)
    (hprev_p : ∀ i ∈ a, i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G →
      (sd.toSource.layout hg).previousNames i ∈ genericSubmodel
        (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G ∧
      b₁.map ((sd.toSource.layout hg).previousNames i) = (sd.toSource.layout hg').previousNames i)
    (hηT_K₁ : η_T ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hηr_K₁ : η_r₀ ∈ genericSubmodel (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hηT_N₁ : IsName ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)).P η_T)
    (hηT_vi₁ : val (part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ) η_T = τ_T)
    (hηr_N₁ : IsName ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)).P η_r₀)
    (hηr_vi₁ : val (part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ) η_r₀ = r₀)
    (hτ_Ni₁ : IsName ((sd.toSource.layout hg).order
      (((sd.toSource.layout hg).cut (sd.toSource.index hg hi₁κ) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ)).P τ_T)
    (hτVal : val J_κ τ_T = T)
    (hr₀_i₁ : r₀ ∈ ((sd.toSource.layout hg).order
      (((sd.toSource.layout hg).cut (sd.toSource.index hg hi₁κ) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ)).P)
    (hr₀_Jκ : r₀ ∈ J_κ)
    (h1_Uk : aleph1In (((sd.toSource.layout hg).world hH_κ).extend
      ((sd.toSource.layout hg).order hH_κ) hJ_κ).carrier = aleph1In M.carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend
      ((sd.toSource.layout hg).order hH_κ) hJ_κ).carrier T) :
    IsName ((sd.toSource.layout hg').order hH_κ').P (val H_κ' (b₁.map η_T)) ∧
    val J_κ' (val H_κ' (b₁.map η_T)) = T ∧
    val H_κ' (b₁.map η_r₀) ∈ J_κ' ∧
    T ⊆ binPairs (((sd.toSource.layout hg').world hH_κ').extend
      ((sd.toSource.layout hg').order hH_κ') hJ_κ').carrier := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier; let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
  let hi₁δ := sd.toSource.index hg hi₁κ; let hi₁δ' := sd.toSource.index hg' hi₁κ
  let K₁ := genericSubmodel R K₀ G
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
  have hsub_i₁_a := (isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a
  have hcut_ok (i : ZFSet.{u}) (hi : i ∈ κ) :=
    cut_fits_and_binPairs sd hg hPane.toHThetaSize hθN hhor_κ_fits hWκ_ok hi
  have hH_i₁_gen₂ : IsGeneric (L₂.hor hi₁δ') (part (L₁.hor hi₁δ) H_κ) :=
    hH_i₁_eq.symm ▸ (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ'
  obtain ⟨b_i₁, hb_i₁_val, hb_i₁_ord⟩ := equiv_bridge_at_cut sd hg hg' hX₁ hPane haκ hi₁κ hi₁a
    hsame hN_eq hH_κ hθN hhor_κ_fits hWκ_ok hH_i₁_gen₂ b₁ hEK₁ hTK₁ hi₁K₁ hmapE hmapT
    hprev_c hprev_p
  have hhor_P_i₁_map : b₁.map (L₁.hor hi₁δ).P = (L₂.hor hi₁δ').P :=
    (bridge_record_eq_parts b₁ (L₁.read hi₁δ ▸ b₁.source.lookup hEK₁ hi₁K₁)
      (by rw [← L₁.read hi₁δ, b₁.lookup hEK₁ hi₁K₁, hmapE, hmapi₁, L₂.read hi₁δ']; rfl)).2.2.1
  have hval_p {η τ : ZFSet.{u}} (hηK₁ : η ∈ K₁) (hηN : IsName (L₁.hor hi₁δ).P η)
      (hηv : val (part (L₁.hor hi₁δ) H_κ) η = τ) : val H_κ' (b₁.map η) = b_i₁.map τ := by
    have hη'N : IsName (L₂.hor hi₁δ').P (b₁.map η) := hhor_P_i₁_map ▸ b₁.name
      (b₁.source.unpair (L₁.read hi₁δ ▸ b₁.source.lookup hEK₁ hi₁K₁)).1 hηK₁ hηN
    exact (val_cut_eq (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)) hη'N).trans
      ((congrArg (fun S ↦ val S (b₁.map η)) hH_i₁_eq.symm).trans
        ((hb_i₁_val η hηK₁ hηN).symm.trans (congrArg b_i₁.map hηv)))
  have hηT_val' := hval_p hηT_K₁ hηT_N₁ hηT_vi₁
  have hηr_val' := hval_p hηr_K₁ hηr_N₁ hηr_vi₁
  have hord_i₁_eq := order_eq_of_same sd.toSource hg hg' hsame (sd.recipe_eq hg)
    (sd.recipe_eq hg') hsub_i₁_a hi₁δ hi₁δ' hH_i₁ hH_i₁_gen₂
  have hP_old_eq : (L₁.order hH_i₁).P =
      (L₂.old hH_κ' hi₁δ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P :=
    (ZFSet.pair_inj.mp hord_i₁_eq).1.trans
      ((ZFSet.pair_inj.mp (ord_record_congr L₂ hi₁δ' hH_i₁_eq hH_i₁_gen₂ _)).1.trans
        (congrArg ForcingPoset.P (L₂.old_eq hH_κ' hi₁δ' _)).symm)
  have hW_i₁_eq := (world_eq_of_hor_eq hN_eq hi₁δ hi₁δ'
    (hsame.records i₁ hsub_i₁_a hi₁δ hi₁δ').1 hH_i₁ hH_i₁_gen₂).symm
  let b_i₁' := bridgeCastRight hW_i₁_eq b_i₁
  have hc_i₁ := cut_old_at_kappa L₁ limit_aleph2In hκδ hH_κ hi₁κ
  have hc_i₁' := cut_old_at_kappa L₂ limit_aleph2In hκδ' hH_κ' hi₁κ
  have hJ_i₁_gen := generic_of_later (L₁.old_eq hH_κ hi₁δ _) (hc_i₁.generic hJ_κ)
  have hτ_K_i₁ := (mem_genericSubmodel_iff (L₁.hor hi₁δ) hH_i₁.one_mem).mpr
    ⟨η_T, hηT_K₁, hηT_N₁, hηT_vi₁⟩
  have hr₀_K_i₁ := (mem_genericSubmodel_iff (L₁.hor hi₁δ) hH_i₁.one_mem).mpr
    ⟨η_r₀, hηr_K₁, hηr_N₁, hηr_vi₁⟩
  have hT_val_i₁ := (val_cut_eq hc_i₁
    (by rw [L₁.old_eq hH_κ hi₁δ _]; exact hτ_Ni₁)).symm.trans hτVal
  have hord_i₁_K := (mem_genericSubmodel_iff (L₁.hor hi₁δ) hH_i₁.one_mem).mpr
    ⟨L₁.code i₁, (hprev_c i₁ hi₁a hi₁K₁).1, (L₁.name hi₁δ).isName, (L₁.live hH_i₁).code⟩
  have hm_ord_i₁ : b_i₁'.map (record (L₁.order hH_i₁)) = record (L₁.order hH_i₁) :=
    (congrArg b_i₁.map (L₁.live hH_i₁).code.symm).trans
      ((hb_i₁_val _ (hprev_c i₁ hi₁a hi₁K₁).1 (L₁.name hi₁δ).isName).trans
        ((by rw [(hprev_c i₁ hi₁a hi₁K₁).2, hH_i₁_eq] :
            val (part (L₁.hor hi₁δ) H_κ) (b₁.map (L₁.code i₁)) =
            val (part (L₂.hor hi₁δ') H_κ') (L₂.code i₁)).trans
          ((L₂.live ((L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic
              hH_κ')).code.trans
            ((ord_record_congr L₂ hi₁δ' hH_i₁_eq.symm
              ((L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ')
              hH_i₁_gen₂).trans hord_i₁_eq.symm))))
  obtain ⟨hOiP, hOiL, hOi1, hmOiP, hmOiL, hmOi1⟩ :=
    bridge_fix_record_parts b_i₁' hord_i₁_K hm_ord_i₁
  have hO_fits := ((hcut_ok i₁ hi₁κ).2 _ hH_i₁).1
  have h1_i₁_eq := ((hX₁.preserved hi₁δ).quiet hH_i₁ _ hJ_i₁_gen).aleph1
  obtain ⟨b_j₁, hb_j₁_val, -⟩ := lift_bridge b_i₁' hO_fits hOiP hOiL hOi1
    (layout_order_aleph2CC sd hg hX₁ hi₁δ
      (by rw [sd.toSource.second hg]; exact isOrdinal_aleph2In.subset_of_mem hi₁κ) hH_i₁)
    hO_fits hmOiP hmOiL hmOi1 hJ_i₁_gen hJ_i₁_gen
    (fun r hr hrK ↦ (hb_i₁_ord r hr hrK).2 _ hJ_i₁_gen) h1_i₁_eq h1_i₁_eq
  have h1_i₁_M := h1_i₁_eq.trans
    ((ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hi₁δ) hH_i₁).trans (sd.toSource.first hg))
  have hT_i₁ := binary_souslin_descend (fun x hx ↦ by
      obtain ⟨σ, hσ, hσN, rfl⟩ := hx
      have hσN' : IsName (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P σ := by
        rw [L₁.old_eq hH_κ hi₁δ _]; exact hσN
      rw [← val_cut_eq hc_i₁ hσN']
      exact ⟨σ, (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).extension H_κ hσ,
        isName_mono hc_i₁.sub hσN', rfl⟩) (h1_i₁_M.trans h1_Uk.symm) hT
  have hT_fix := b_j₁.fixes_binary_souslin_tree
    ((mem_genericSubmodel_iff (L₁.order hH_i₁) hJ_i₁_gen.one_mem).mpr
      ⟨τ_T, hτ_K_i₁, hτ_Ni₁, hT_val_i₁⟩) hT_i₁
  have hτ'_name_old : IsName (L₂.old hH_κ' hi₁δ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P
      (b_i₁.map τ_T) := hP_old_eq ▸ hmOiP ▸ b_i₁'.name hOiP hτ_K_i₁ hτ_Ni₁
  refine ⟨by rw [hηT_val']; exact isName_mono hc_i₁'.sub hτ'_name_old,
    by rw [hηT_val']; exact (val_cut_eq hc_i₁' hτ'_name_old).trans
         (hJ_i₁_eq.symm ▸ ((hb_j₁_val τ_T hτ_K_i₁ hτ_Ni₁).symm.trans (hT_val_i₁.symm ▸ hT_fix))),
    by rw [hηr_val']; exact ((Set.ext_iff.mp hJ_i₁_eq (b_i₁.map r₀)).mp
         ⟨by rw [L₁.old_eq hH_κ hi₁δ _]; exact (hb_i₁_ord r₀ hr₀_i₁ hr₀_K_i₁).1,
          (((hb_i₁_ord r₀ hr₀_i₁ hr₀_K_i₁).2 _ hJ_i₁_gen).mp
            ⟨by rw [L₁.old_eq hH_κ hi₁δ _]; exact hr₀_i₁, hr₀_Jκ⟩).2⟩).2,
    fun t ht ↦ ?_⟩
  let : TransitiveModel ((L₂.world hH_κ').extend _ hJ_κ').carrier :=
    ((L₂.world hH_κ').extend _ hJ_κ').model
  let : TransitiveModel ((L₁.world hH_i₁).extend _ hJ_i₁_gen).carrier :=
    ((L₁.world hH_i₁).extend _ hJ_i₁_gen).model
  obtain ⟨α', hα', hfn⟩ := hT_i₁.1 t ht
  obtain ⟨σ', hσ'W, hσ'N, hσ'v⟩ := TransitiveModel.trans
    (M := ((L₁.world hH_i₁).extend _ hJ_i₁_gen).carrier)
    (⟨τ_T, b_i₁'.source.inside hτ_K_i₁, hτ_Ni₁, hT_val_i₁⟩ :
      T ∈ ((L₁.world hH_i₁).extend _ hJ_i₁_gen).carrier) ht
  have hσ'W_κ' : σ' ∈ (L₂.world hH_κ').carrier :=
    (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).extension H_κ'
      (by have h2 := congrArg (fun S ↦ genericExtension (M.extend R hg').carrier (L₂.hor hi₁δ').P S)
            hH_i₁_eq
          exact h2 ▸ (show σ' ∈ (L₂.world hH_i₁_gen₂).carrier by rwa [hW_i₁_eq]))
  have h1U' := (omegaCovers_of_noNew_aleph2CC _ _
    (noNew_of_quiet (((sd.guided hg').choose_spec.preserved hκδ').quiet hH_κ'))
    (layout_order_aleph2CC sd hg' (sd.guided hg').choose_spec hκδ'
      (by rw [sd.toSource.second hg']) hH_κ') hJ_κ').aleph1.trans
    ((ccc_preserves_aleph1 _ ((sd.chainAt hg').hor_ccc hκδ') hH_κ').trans (sd.toSource.first hg'))
  exact (mem_powersetIn (prod_mem aleph1In_mem
    (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mpr
    ⟨hc_i₁'.extension J_κ' ⟨σ', hσ'W_κ', hP_old_eq ▸ hσ'N, by rw [hJ_i₁_eq.symm, hσ'v]⟩,
     fun _ hp ↦ let ⟨_, hx, _, hb', e⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
       e ▸ ZFSet.pair_mem_prod.mpr
         ⟨isOrdinal_aleph1In.mem_trans hx (h1U'.symm ▸ h1_i₁_M ▸ hα'), hb'⟩⟩

/-- Final Souslin-tree elimination in `U_final = N₁[H_κ][J_κ]`: no binary Souslin tree exists. -/
theorem no_binary_souslin_tree_final {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T : ZFSet.{u}} (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) :
    False := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier; let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  obtain ⟨f, hfM, hf_func, D, hDM, hD_sz, hmove⟩ := sd.symmetry_with_func
  obtain ⟨i_star, hi_star, i₁, hi₁κ, hstar_sub_i₁, τ_T, r₀, p₀, η_T, η_r₀, ρ_T, ρ_r₀, ρ_p₀,
      hτ_Wstar, hτ_Nstar, hτ_Ni₁, hτVal, hr₀_star, hr₀_i₁, hr₀_Jκ, hp₀_i₁, hp₀_Hκ,
      hηT_N1, hηT_N₁, hηT_vi₁, hηT_name_κ, hηT_vκ, hηr_N1, hηr_N₁, hηr_vi₁, hηr_name_κ, hηr_vκ,
      hρT_M, hρT_N, hρT_v, hρr_M, hρr_N, hρr_v, hρp_M, hρp_N, hρp_v, hF_unb⟩ :=
    locate_tree_data sd hg hX₁ hH_κ hJ_κ hTU hT
  have hi_star_δ := sd.toSource.index hg hi_star; have hi₁δ := sd.toSource.index hg hi₁κ
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
  have h1W := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ).trans
    (sd.toSource.first hg)
  obtain ⟨φ₁, hφ₁⟩ := isAtCut_uniform.{u} markAll
  obtain ⟨φ₂, hφ₂⟩ := isPackTable_uniform.{u} markAll
  obtain ⟨α, hαM, hαO, hEA, hTA, hκA, hcodeκA, hcodeA, hprevA, hrefl₁, hrefl₂⟩ :=
    exists_reflect_stage_ground sd hg φ₁ φ₂
  have hcM (x : ZFSet.{u}) (hx : x ∈ M.carrier) := check_mem (empty_mem M.carrier) hx
  let c₀ := check ∅ ZFSet.omega.{u}; let c₁ := check ∅ (aleph1In M.carrier)
  let c₂ := check ∅ (zfNat.{u} 2); let cc₀ := check ∅ c₀; let cc₁ := check ∅ c₁
  let cc₂ := check ∅ c₂
  let l₀ := [D, sd.E_name, sd.T_name, R.P, R.le, R.one, α, i₁, ρ_T, ρ_r₀, ρ_p₀,
    c₀, c₁, c₂, cc₀, cc₁, cc₂, ∅]
  obtain ⟨X₀, hX₀M, hX₀_mem, hX₀sz⟩ := list_set_mem_small (M := M) l₀ fun x hx ↦ by
    simp only [l₀, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hDM, sd.E_mem, sd.T_mem, R.P_mem, R.le_mem, R.one_mem, hαM,
      TransitiveModel.trans aleph2In_mem hi₁κ, hρT_M, hρr_M, hρp_M,
      hcM _ omega_mem, hcM _ aleph1In_mem,
      hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)),
      hcM _ (hcM _ omega_mem), hcM _ (hcM _ aleph1In_mem),
      hcM _ (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))), empty_mem _]
  obtain ⟨B₀, θ, K₀, a, -, -, hPane, hX₀K, -, hκK₀, -, ha_eq, haκ, ha_lim, ha_ns, ha_cl,
      -, hVα_sp, hbounds_R, hbounds_all⟩ :=
    exists_pane_and_bounds sd hg hfM hf_func hX₀M hX₀sz hαM hαO
  obtain ⟨hθN, hhor_κ_fits, hWκ_ok⟩ := hbounds_all G hg
  have hmK {x : ZFSet.{u}} (hx : x ∈ l₀) : x ∈ K₀ := hX₀K (hX₀_mem x hx)
  have hspN {x : ZFSet.{u}} (hx : x ∈ K₀) : x ∈ HThetaSpace N₁.carrier θ := by
    obtain ⟨hxM, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hPane.mem hPane.regular.1).mp (hPane.member hx)
    exact (mem_heredCardLtIn hθN.mem hθN.regular.1).mpr
      ⟨subset_genericExtension _ hg.one_mem hxM, μ, hμθ,
        HasInjectionIn.in_larger_model hμi (subset_genericExtension _ hg.one_mem)⟩
  have hVαH := hVα_sp hθN
  have hηr_H : η_r₀ ∈ HThetaSpace N₁.carrier θ := hρr_v ▸ val_mem_heredCardLtIn M R hPane.mem
    hPane.regular hPane.omega hbounds_R.points hg (hPane.member (hmK (by simp [l₀]))) hρr_N
  have hηT_H : η_T ∈ HThetaSpace N₁.carrier θ := hρT_v ▸ val_mem_heredCardLtIn M R hPane.mem
    hPane.regular hPane.omega hbounds_R.points hg (hPane.member (hmK (by simp [l₀]))) hρT_N
  have hF_psi := forcesInHTheta_psiHor_of_unbounded sd hg hX₁ hθN hhor_κ_fits hWκ_ok
    (hH_κ.subset hp₀_Hκ) (hθN.down hVαH hcodeκA) hηr_H hηT_H hηr_name_κ hηT_name_κ
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂])))
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂])))
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂])))
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂])))
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂])))
    (hspN (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))) hF_unb
  have haδ := sd.toSource.index hg haκ; have ha_sub := isOrdinal_aleph2In.subset_of_mem haκ
  have hH_a := (L₁.cut haδ hκδ ha_sub).generic hH_κ
  have hord_cut_a := cut_old_at_kappa L₁ limit_aleph2In hκδ hH_κ haκ
  have hJ_a := generic_of_later (L₁.old_eq hH_κ haδ ha_sub) (hord_cut_a.generic hJ_κ)
  let U_a := (L₁.world hH_a).extend _ hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  by_cases hmark : T ∈ CaptureMarks.targets P_a
  · exact case_marked_destroys sd hg hX₁ hH_κ hJ_κ haκ hT (fun _ ↦ hmark)
  · have h1_Wa := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc haδ) hH_a).trans
      (sd.toSource.first hg)
    have h1_Ua := ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1.trans h1_Wa
    have h1_Uk := (omegaCovers_of_noNew_aleph2CC _ _
      (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ))
      (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ)
      hJ_κ).aleph1.trans h1W
    have hi₁a : i₁ ∈ a := ha_eq ▸ ZFSet.mem_inter.mpr ⟨hmK (by simp [l₀]), hi₁κ⟩
    have hstar_a := hstar_sub_i₁.trans ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a)
    have hτ_Wa : τ_T ∈ (L₁.world hH_a).carrier := (L₁.cut hi_star_δ haδ hstar_a).extension _ (by
      rwa [(Set.ext fun _ ↦ by simp only [mem_part]; exact ⟨fun ⟨a, _, c⟩ ↦ ⟨a, c⟩,
        fun ⟨a, c⟩ ↦ ⟨a, (L₁.cut hi_star_δ haδ hstar_a).sub a, c⟩⟩ :
        part (L₁.hor hi_star_δ) (part (L₁.hor haδ) H_κ) = part (L₁.hor hi_star_δ) H_κ)])
    have hτ_Na : IsName (L₁.order hH_a).P τ_T := isName_mono (by
      have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_star haκ hstar_a
      rw [L₁.old_eq hH_κ hi_star_δ _, L₁.old_eq hH_κ haδ _] at h; exact h) hτ_Nstar
    have hTUa : T ∈ U_a.carrier := ⟨τ_T, hτ_Wa, hτ_Na,
      (val_cut_eq hord_cut_a (by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hτ_Na)).symm.trans hτVal⟩
    have hT_Ua := binary_souslin_descend (fun x hx ↦ by
        obtain ⟨σ, hσ, hσN, rfl⟩ := hx
        exact hord_cut_a.extension J_κ ⟨σ, (L₁.cut haδ hκδ ha_sub).extension H_κ hσ,
          by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hσN, rfl⟩) (h1_Ua.trans h1_Uk.symm) hT
    obtain ⟨A₀, hA₀U, hA₀pair, hA₀unc⟩ := exists_pair_antichain_of_not_target U_a P_a
      ((hX₁.preserved haδ).keeps hH_a _ hJ_a) (mem_trees.mpr ⟨hTUa, hT_Ua⟩) hmark
    obtain ⟨F, hFM, hF_sz, hF_move⟩ := hmove G hg a haκ ha_cl ha_lim ha_ns
    obtain ⟨A₁, hA₁U, C, hCM, hA₁pair, hA₁unc, hCsub, hCsz, hA₁sub⟩ :=
      cover_pair_antichain_supports sd hg hX₁ haκ hH_a hJ_a hA₀U hFM hF_sz hA₀pair hA₀unc
    obtain ⟨G', hg', hagree, hsame, hdisc⟩ := hF_move C hCM hCsub hCsz
    obtain ⟨hθN', hhor_κ'_fits, hWκ'_ok⟩ := hbounds_all G' hg'
    let L₂ := sd.toSource.layout hg'; let hκδ' := sd.toSource.last hg'
    let haδ' := sd.toSource.index hg' haκ; let hi₁δ' := sd.toSource.index hg' hi₁κ
    obtain ⟨H_κ', hH_κ', J_κ', hJ_κ', hH_part_eq, hJ_part_eq, B, hBU', hBT, hBanti, hBunc'⟩ :=
      push_commute_and_extend sd hg hg' hX₁ haκ hsame hdisc hH_a hJ_a
        h1_Ua hTUa hT_Ua hA₁U hA₁pair hA₁unc hA₁sub
    have hsub_i₁_a := (isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a
    have hH_i₁_eq := part_sub_eq_of_eq (L₁.cut hi₁δ haδ hsub_i₁_a).sub
      (L₂.cut hi₁δ' haδ' hsub_i₁_a).sub
      (ZFSet.pair_inj.mp (hsame.records i₁ hsub_i₁_a hi₁δ hi₁δ').1).1 hH_part_eq.symm
    have hJ_i₁_eq := part_sub_eq_of_eq
      (ord_P_sub_of_subset L₁ hκδ hH_κ hi₁κ haκ hsub_i₁_a)
      (ord_P_sub_of_subset L₂ hκδ' hH_κ' hi₁κ haκ hsub_i₁_a) (by
        rw [L₁.old_eq hH_κ hi₁δ _, L₂.old_eq hH_κ' hi₁δ' _]
        have g₂ : IsGeneric (L₂.hor hi₁δ') (part (L₁.hor hi₁δ) H_κ) :=
          hH_i₁_eq.symm ▸ (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ'
        exact (ZFSet.pair_inj.mp ((order_eq_of_same sd.toSource hg hg' hsame
          (sd.recipe_eq hg) (sd.recipe_eq hg') hsub_i₁_a hi₁δ hi₁δ' hH_i₁ g₂).trans
          (ord_record_congr L₂ hi₁δ' hH_i₁_eq g₂ _))).1) hJ_part_eq.symm
    -- Lift identity bridge `b₁` from `Pane M θ K₀` to `N₁ → N₂`.
    have hN_eq : N₁ = M.extend R hg' := ctm_ext hsame.world
    let K₁ := genericSubmodel R K₀ G
    obtain ⟨b₁_raw, hb₁_val, -⟩ := lift_identity_bridge sd hg hg' hPane hbounds_R
      (hmK (by simp [l₀, R])) (hmK (by simp [l₀, R])) (hmK (by simp [l₀, R]))
      (hmK (by simp [l₀])) ha_eq hD_sz hagree
    let b₁ := bridgeCastRight hsame.world.symm b₁_raw
    have hEK₁ : L₁.E ∈ K₁ := (mem_genericSubmodel_iff R hg.one_mem).mpr
      ⟨sd.E_name, hmK (by simp [l₀]), sd.E_isName,
        (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1.symm⟩
    have hTK₁ : L₁.T ∈ K₁ := (mem_genericSubmodel_iff R hg.one_mem).mpr
      ⟨sd.T_name, hmK (by simp [l₀]), sd.T_isName,
        (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.2.1.symm⟩
    have hmapE : b₁.map L₁.E = L₂.E := by
      change b₁_raw.map L₁.E = L₂.E
      rw [show L₁.E = val G sd.E_name from (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1,
        hb₁_val _ (hmK (by simp [l₀])) sd.E_isName]
      exact (sd.chain hg').choose_spec.2.2.2.2.2.2.2.2.2.2.1.symm
    have hmapT : b₁.map L₁.T = L₂.T := by
      change b₁_raw.map L₁.T = L₂.T
      rw [show L₁.T = val G sd.T_name from (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.2.1,
        hb₁_val _ (hmK (by simp [l₀])) sd.T_isName]
      exact (sd.chain hg').choose_spec.2.2.2.2.2.2.2.2.2.2.2.1.symm
    have hck_K₁ {x : ZFSet.{u}} (hx : x ∈ K₀) : x ∈ K₁ ∧ b₁.map x = x :=
      ⟨(mem_genericSubmodel_iff R hg.one_mem).mpr
          ⟨check R.one x, check_mem_model hPane.toElemModel (hmK (by simp [l₀, R])) hx,
            isName_check R.one_mem_P _, val_check hg.one_mem _⟩,
       by change b₁_raw.map x = x
          conv_lhs => rw [← val_check hg.one_mem x]
          rw [hb₁_val _ (check_mem_model hPane.toElemModel (hmK (by simp [l₀, R])) hx)
            (isName_check R.one_mem_P _), val_check hg'.one_mem]⟩
    have hκK₁ := (hck_K₁ hκK₀).1
    have hmapκ : b₁.map κ = κ := by
      have h := bridge_fixes_aleph2In b₁ (by rw [sd.toSource.second hg]; exact hκK₁)
      rwa [sd.toSource.second hg] at h
    obtain ⟨hαK₁, hmapα⟩ := hck_K₁ (x := α) (hmK (by simp [l₀]))
    obtain ⟨hcode_κ_pair, hprev_c, hprev_p⟩ := bridge_codes_at_a sd hg hg' hφ₁ hφ₂ hN_eq b₁
      hαM hαO hαK₁ hmapα hθN hVαH hEA hTA hκA hcodeκA hcodeA hprevA hrefl₁ hrefl₂
      hEK₁ hTK₁ hκK₁ hmapκ hmapE hmapT haκ
    have hηT_K₁ : η_T ∈ K₁ := (mem_genericSubmodel_iff R hg.one_mem).mpr
      ⟨ρ_T, hmK (by simp [l₀]), hρT_N, hρT_v⟩
    have hηr_K₁ : η_r₀ ∈ K₁ := (mem_genericSubmodel_iff R hg.one_mem).mpr
      ⟨ρ_r₀, hmK (by simp [l₀]), hρr_N, hρr_v⟩
    have hp₀_K₁ : p₀ ∈ K₁ := (mem_genericSubmodel_iff R hg.one_mem).mpr
      ⟨ρ_p₀, hmK (by simp [l₀]), hρp_N, hρp_v⟩
    have hm_p₀ := bridge_simple b₁ hp₀_K₁ (sd.toSource.real hg i₁ hi₁κ hi₁δ p₀ hp₀_i₁)
    obtain ⟨hcc₀K, hmcc₀⟩ := hck_K₁ (x := cc₀) (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
    obtain ⟨hcc₁K, hmcc₁⟩ := hck_K₁ (x := cc₁) (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
    obtain ⟨hcc₂K, hmcc₂⟩ := hck_K₁ (x := cc₂) (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
    obtain ⟨hHκP, hHκLe, hmHκP, hmHκL⟩ := bridge_record_eq_parts b₁
      (L₁.read hκδ ▸ b₁.source.lookup hEK₁ hκK₁)
      (by rw [← L₁.read hκδ, b₁.lookup hEK₁ hκK₁, hmapE, hmapκ, L₂.read hκδ']; rfl)
    have hF_psi₂ := bridge_transfer_psiHor b₁_raw (L₁.hor hκδ) (L₂.hor hκδ')
      hhor_κ_fits hhor_κ'_fits hHκP hHκLe hmHκP hmHκL hp₀_K₁ hm_p₀
      hcc₀K hmcc₀ hcc₁K hmcc₁ hcc₂K hmcc₂ hcode_κ_pair.1 hcode_κ_pair.2 hηr_K₁ hηT_K₁ hF_psi
    obtain ⟨hτ'_O_κ', hT_eval', hr₀'_J', hT_sub_bp'⟩ := equiv_cut_fixes_tree sd hg hg' hX₁
      hPane haκ hi₁κ hi₁a hsame hN_eq hH_κ hJ_κ hH_κ' hJ_κ' hθN hhor_κ_fits hWκ_ok
      hH_i₁_eq hJ_i₁_eq b₁ hEK₁ hTK₁ (hck_K₁ (x := i₁) (hmK (by simp [l₀]))).1
      (hck_K₁ (x := i₁) (hmK (by simp [l₀]))).2 hmapE hmapT hprev_c hprev_p
      hηT_K₁ hηr_K₁ hηT_N₁ hηT_vi₁ hηr_N₁ hηr_vi₁ hτ_Ni₁ hτVal hr₀_i₁ hr₀_Jκ h1_Uk hT
    exact final_eval_refute sd hg hg' hPane hH_κ hH_κ' hJ_κ' hθN' hhor_κ'_fits hWκ'_ok
      hi₁κ hp₀_i₁ hp₀_Hκ hH_i₁_eq b₁_raw (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
      (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
      (hmK (by simp [l₀, c₀, c₁, c₂, cc₀, cc₁, cc₂]))
      (hcode_κ_pair.2 ▸ b₁_raw.image hcode_κ_pair.1) hηr_K₁ hηT_K₁
      (by change IsName _ (b₁.map η_r₀); rw [← hmHκP]; exact b₁.name hHκP hηr_K₁ hηr_name_κ)
      (by change IsName _ (b₁.map η_T); rw [← hmHκP]; exact b₁.name hHκP hηT_K₁ hηT_name_κ)
      hF_psi₂ hτ'_O_κ' hT_eval' hr₀'_J' hBU' hBT hBanti hBunc' hT_sub_bp'

end TopologyByExample.Forcing.CaptureFinal
