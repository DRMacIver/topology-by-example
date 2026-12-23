/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Engine
public import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# The tree poset and chains of submodels

Let `T` be an internal chain of countable elementary submodels, and let `p` be a condition of
the tree poset which belongs to all of them. Then some `q ≤ p` is generic for all members of the
chain. For the induction on the chain we also keep a finite set of nodes free, whose level `γ` is
not below the heights of the submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C D E F G K L N Q R T U W X Y Z a b c d e p q r s t w x y γ δ θ : ZFSet.{u}}

/-- The bounded form of being generic for the submodel `N`. -/
@[expose] def Gen (P N q : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ x ∈ D, x ∈ P) → (∀ x ∈ P, ∃ d ∈ D, CondLe d x) → ∀ r ∈ P, CondLe r q →
    ∃ d ∈ D, d ∈ N ∧ ∃ s ∈ P, CondLe s r ∧ CondLe s d

/-- Being generic is a bounded relation. -/
theorem pureDelta0_gen (P N q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Gen (ρ P) (ρ N) (ρ q)) :=
  (PureDelta0.ball N ((PureDelta0.ball 0 (PureDelta0.mem 0 (P + 2))).imp
    ((PureDelta0.ball (P + 1) (.bex 1 (pureDelta0_condLe 0 1))).imp
      (.ball (P + 1) ((pureDelta0_condLe 0 (q + 2)).imp (.bex 1 ((PureDelta0.mem 0 (N + 3)).and
        (.bex (P + 3) ((pureDelta0_condLe 0 2).and (pureDelta0_condLe 0 1)))))))))).of_iff
          fun _ ↦ Iff.rfl

/-- The two forms of being generic are equivalent. -/
theorem gen_iff (hq : q ∈ conds V) :
    Gen (conds V) N q ↔ IsNGenericIn V (treePoset V) N q := by
  constructor
  · refine fun h ↦ ⟨hq, fun D hD hDs hd r hr ↦ ?_⟩
    obtain ⟨hrP, -, hrq⟩ := le_iff.mp hr
    obtain ⟨d, hdD, hdN, s, hs, h₁, h₂⟩ := h D hD (fun x hx ↦ hDs hx) (fun x hx ↦ by
      obtain ⟨d, hd, hdx⟩ := hd x hx
      exact ⟨d, hd, (le_iff.mp hdx).2.2⟩) r hrP hrq
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, s, hs, le_iff.mpr ⟨hs, hrP, h₁⟩,
      le_iff.mpr ⟨hs, hDs hdD, h₂⟩⟩
  · rintro ⟨-, h⟩ D hD hDs hd r hr hrq
    obtain ⟨d, hdD, s, hs, h₁, h₂⟩ := h D hD (fun x hx ↦ hDs x hx) (fun x hx ↦ by
      obtain ⟨d, hd, hdx⟩ := hd x hx
      exact ⟨d, hd, le_iff.mpr ⟨hDs d hd, hx, hdx⟩⟩) r (le_iff.mpr ⟨hr, hq, hrq⟩)
    obtain ⟨hdD, hdN⟩ := ZFSet.mem_inter.mp hdD
    exact ⟨d, hdD, hdN, s, hs, (le_iff.mp h₁).2.2, (le_iff.mp h₂).2.2⟩

/-- Being generic passes to smaller conditions. -/
theorem Gen.mono (h : Gen (conds V) N q) (hp : CondLe p q) : Gen (conds V) N p :=
  fun D hD hDs hd r hr hrp ↦ h D hD hDs hd r hr (hrp.trans hp)

/-- A condition spreads its promises at every height not below that of a submodel containing it,
and all its nodes are below that height. -/
theorem spread_of_mem (hK : Model V θ K) (hP : conds V ∈ K) (hp : ZFSet.pair a F ∈ conds V)
    (hpK : ZFSet.pair a F ∈ K) (hδ : δ ∈ aleph1In V) (hKδ : Model.height V K ⊆ δ) :
    Spread V a F δ ∧ ∀ c ∈ a, LevLe c δ := by
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  obtain ⟨-, ⟨-, hFp, hFc⟩, -, -, hsp⟩ := pair_mem_conds.mp hp
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ c ∈ ρ 1, LevLe c (ρ 0)) ∧
      ∀ Z ∈ ρ 2, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧
        Free s (ρ 1)) :=
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)).and (pureDelta0_spread 3 1 2 0)
  obtain ⟨α, hαK, hα, hl, hs⟩ := hK.witness (hK.aleph1 hP) hR [a, F, fins V]
    (by simp [haK, hFK, model_fins_mem hK hP]) (fun _ _ ↦ Iff.rfl) hsp
  have hαδ : α ⊆ δ := (isOrdinal_aleph1In.mem hδ).isTransitive _ (hKδ (mem_height hαK hα))
  exact ⟨(show Spread V a F α from hs).raise hFp hα hl hδ hαδ, fun c hc ↦ (hl c hc).mono hαδ⟩

/-- **Extending a condition into a submodel.** If the condition `p ∈ K` has extensions in `X`
keeping any finite set of nodes free, for `X ∈ K`, then it has one in `K` for which given
branches remain free. -/
theorem exists_keep (hK : Model V θ K)
    (hpK : ZFSet.pair a F ∈ K) (hKδ : Model.height V K ⊆ δ) (hX : X ∈ K) (hXs : X ⊆ conds V)
    (hγK : γ ∈ K) (hγ : γ ∈ aleph1In V) (hB : B ∈ fbr V) (hpB : Keeps V δ (ZFSet.pair a F) B)
    (hex : ∀ s ∈ fins V, (∀ c ∈ s, Lev c γ) → Free s a → ∃ b G, ZFSet.pair b G ∈ X ∧
      CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ (∀ c ∈ b, LevLe c γ) ∧ Free s b) :
    ∃ q ∈ X, q ∈ K ∧ CondLe q (ZFSet.pair a F) ∧ Keeps V δ q B := by
  obtain ⟨hBr, _, _, he, hfr⟩ := hpB
  rw [← (ZFSet.pair_inj.mp he).1] at hfr
  let B₂ := ZFSet.sep (fun d ↦ ∃ T x, d = ZFSet.pair T x ∧ T ∈ K) B
  have hB₂ : B₂ ⊆ B := ZFSet.sep_subset
  have hBr₂ (d) (hd : d ∈ B₂) := hBr d (hB₂ hd)
  have hF₂ := funs_of_branch hBr₂
  have hf₂ : Set.Finite {x | x ∈ B₂} := (mem_fbr.mp hB).2.subset fun _ h ↦ hB₂ h
  have hsK := model_cut_mem hK hF₂ hf₂ (fun T x h ↦ by
    obtain ⟨-, _, _, he, hT⟩ := ZFSet.mem_sep.mp h
    rwa [(ZFSet.pair_inj.mp he).1]) hγK
  have hsf := cut_mem_fins (V := V) (γ := γ) hF₂ hf₂
  obtain ⟨q, hqK, hqX, hqp, b, G, rfl, hbl, hbf⟩ := hK.witness hX (P := fun q ↦
      CondLe q (ZFSet.pair a F) ∧ ∃ b G, q = ZFSet.pair b G ∧ (∀ c ∈ b, LevLe c γ) ∧
        Free (cut V B₂ γ) b)
    ((pureDelta0_condLe 0 1).and (.bex_pair 0 ((PureDelta0.ball 1 (pureDelta0_levLe 0 5)).and
      (pureDelta0_free 5 1)))) [ZFSet.pair a F, γ, cut V B₂ γ] (by simp [hpK, hγK, hsK])
    (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨b, G, h₁, h₂, h₃, h₄⟩ := hex _ hsf (fun c hc ↦ (mem_cut.mp hc).2.1)
        fun c hc e he hec ↦ by
          obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
          exact hfr d (hB₂ hd) e he (hec.trans hcd)
      exact ⟨_, h₁, h₂, b, G, rfl, h₃, h₄⟩)
  refine ⟨_, hqX, hqK, hqp, hBr, b, G, rfl, fun d hd e he hed ↦ ?_⟩
  have hbK := hK.countable_subset (hK.unpair hqK).1 (pair_mem_conds.mp (hXs hqX)).1.2.2 he
  have hd₂ : d ∈ B₂ := by
    obtain ⟨T, x, rfl, S, y, rfl, rfl, -⟩ := hed
    exact ZFSet.mem_sep.mpr ⟨hd, _, _, rfl, (hK.unpair hbK).1⟩
  obtain ⟨c, hc, hcd⟩ := (hBr d hd).exists_cut hd₂ (hKδ (mem_height hγK hγ))
  exact hbf c hc e he (nodeLe_of_level hF₂ hd₂ hed hcd (hbl e he) (mem_cut.mp hc).2.1)

/-- **Lower bounds from the construction.** -/
theorem exists_limit (hA : A ∈ V) (hAc : A ⊆ conds V) (hU : U ∈ V) (hUc : IsCountableIn V U)
    (hAU : ∀ a F, ZFSet.pair a F ∈ A → a ⊆ U ∧ F ⊆ U) (hδ : δ ∈ aleph1In V)
    (hsp : ∀ a F, ZFSet.pair a F ∈ A → Spread V a F δ ∧ ∀ c ∈ a, LevLe c δ)
    (hW : W ∈ V) (hWc : IsCountableIn V W) {H : ZFSet.{u} → ZFSet.{u} → Prop}
    (hH : Definable2 V H) (h₁ : ∀ w ∈ W, ∀ p ∈ A, ∀ B ∈ fbr V, Keeps V δ p B →
      ∃ q ∈ A, CondLe q p ∧ Keeps V δ q B ∧ H w q)
    (hp : p ∈ A) (hB : B ∈ fbr V) (hpB : Keeps V δ p B) :
    ∃ b G, ZFSet.pair b G ∈ conds V ∧ CondLe (ZFSet.pair b G) p ∧ (∀ c ∈ b, LevLe c δ) ∧
      Free B b ∧ ∀ w ∈ W, ∃ q ∈ A, CondLe (ZFSet.pair b G) q ∧ H w q := by
  have hδV := trans aleph1In_mem hδ
  let S (Z : ZFSet.{u}) := ZFSet.sep (fun s ↦ ZFSet.pair δ s ∈ Z) (fins V)
  have hSm {Z s} : s ∈ S Z ↔ s ∈ fins V ∧ ZFSet.pair δ s ∈ Z := ZFSet.mem_sep
  have hSV {Z} (hZ : Z ∈ V) : S Z ∈ V := sep_mem_of_definable
    (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := V) [δ, Z] (by simp [hδV, hZ])).of_iff
      fun _ _ ↦ Iff.rfl) fins_mem
  have hd : Definable2 V (fun Z y ↦ ∃ Z' Y, y = ZFSet.pair Z' Y ∧ Z' = Z ∧
      (∀ s ∈ Y, s ∈ fins V ∧ ZFSet.pair δ s ∈ Z) ∧ ∀ s ∈ fins V, ZFSet.pair δ s ∈ Z → s ∈ Y) :=
    ((PureDelta0.bex_pair 1 ((PureDelta0.eq 1 2).and ((PureDelta0.ball 0 ((PureDelta0.mem 0 5).and
      (PureDelta0.pair_mem 6 0 3))).and (.ball 4 ((PureDelta0.pair_mem 6 0 3).imp
        (PureDelta0.mem 0 1)))))).toDefinable2 (M := V) [fins V, δ]
          (by simp [fins_mem, hδV])).of_iff fun _ _ ↦ Iff.rfl
  have hPi := inter_mem hU proms_mem
  obtain ⟨𝒴, h𝒴, h𝒴c, hm⟩ := exists_countable_image hd hPi (isCountableIn_of_subset hPi hU
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hUc) fun Z hZ ↦ by
      have hZV := trans hPi hZ
      refine ⟨ZFSet.pair Z (S Z), ⟨pair_mem hZV (hSV hZV), _, _, rfl, rfl,
        fun s hs ↦ hSm.mp hs, fun s hs h ↦ hSm.mpr ⟨hs, h⟩⟩, ?_⟩
      rintro _ ⟨-, _, Y, rfl, rfl, h₁, h₂⟩
      exact congrArg _ (ZFSet.ext fun s ↦ ⟨fun h ↦ hSm.mpr (h₁ s h),
        fun h ↦ h₂ s (hSm.mp h).1 (hSm.mp h).2⟩)
  have hY {Z} (hZ : Z ∈ U) (hZp : Z ∈ proms V) : ZFSet.pair Z (S Z) ∈ 𝒴 :=
    (hm _).mpr ⟨pair_mem (trans hU hZ) (hSV (trans hU hZ)), Z, ZFSet.mem_inter.mpr ⟨hZ, hZp⟩,
      _, _, rfl, rfl, fun s hs ↦ hSm.mp hs, fun s hs h ↦ hSm.mpr ⟨hs, h⟩⟩
  obtain ⟨R, hR, a, F, hr, hrA, rfl, ha, hF, hfr, hw, hgood⟩ := exists_good_run hA hAc hδV hW hWc
    h𝒴 h𝒴c hH h₁ (fun w hw ↦ by
      obtain ⟨-, Z, hZ, Z', Y, rfl, rfl, h₁, h₂⟩ := (hm w).mp hw
      refine ⟨Z', Y, rfl, fun a F hp hZF B hB _ ↦ ?_⟩
      have hBs : B ∩ nodes V ∈ fins V := mem_fins.mpr ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2,
        (mem_fbr.mp hB).2.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
      obtain ⟨s, hs, hsZ, hsE, hsa⟩ := (hsp a F hp).1 Z' hZF _ hBs
      have hsn := (mem_fins.mp hs).1
      exact ⟨s, h₂ s hs hsZ, fbr_of_fins hs, ⟨fun c hc ↦ isBranch_of_node hδ (hsn hc)
        (isPromise_level ((pair_mem_conds.mp (hAc hp)).2.1.2.1 hZF) hsZ hc), a, F, rfl, hsa⟩,
        fun c hc hcB ↦ hsE c hc (ZFSet.mem_inter.mpr ⟨hcB, hsn hc⟩)⟩) hp hB hpB
  obtain ⟨Q, O, hq, hQ, hO⟩ := exists_lower hR hr (fun n ↦ hAc (hrA n)) ha hU hUc
    (fun n ↦ (hAU _ _ (hrA n)).1) (fun n ↦ (hAU _ _ (hrA n)).2) hδ
    (fun n ↦ (hsp _ _ (hrA n)).2) fun n Z hZ E hE ↦ by
      obtain ⟨s, hs, hsE, hsa⟩ := hgood Z _ (hY ((hAU _ _ (hrA n)).2 hZ)
        ((pair_mem_conds.mp (hAc (hrA n))).2.1.2.1 hZ)) n hZ E (mem_fins.mp hE).2
      exact ⟨s, (hSm.mp hs).1, (hSm.mp hs).2, hsE, hsa⟩
  have hle (n) : CondLe (ZFSet.pair Q O) (ZFSet.pair (a n) (F n)) :=
    condLe_pair.mpr ⟨fun c hc ↦ (hQ c).mpr ⟨n, hc⟩, fun c hc ↦ (hO c).mpr ⟨n, hc⟩⟩
  refine ⟨Q, O, hq, hle 0, fun c hc ↦ ?_, fun c hc e he ↦ ?_, fun w h ↦ ?_⟩
  · obtain ⟨n, h⟩ := (hQ c).mp hc
    exact (hsp _ _ (hrA n)).2 c h
  · obtain ⟨n, h⟩ := (hQ e).mp he
    exact hfr n c hc e h
  · obtain ⟨n, hn⟩ := hw w h
    exact ⟨_, hrA n, hle n, hn⟩

/-- A set of nodes is free if its cut to a level above the antichain is free. -/
theorem free_of_cut (hB : B ∈ fins V) (hl : ∀ c ∈ B, Lev c γ) (hδ : δ ∈ aleph1In V) (hδγ : δ ⊆ γ)
    (hb : ∀ c ∈ b, LevLe c δ) (h : Free (cut V B δ) b) : Free B b := fun d hd e he hed ↦ by
  obtain ⟨hBn, -⟩ := mem_fins.mp hB
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp (hBn hd)
  have hdx := lev_pair.mp (hl _ hd)
  obtain ⟨y, hy, hyd, hyx⟩ := exists_restrict (mem_trees.mp hT).2 hx hδ (hdx.symm ▸ hδγ)
  have hle : NodeLe (ZFSet.pair T y) (ZFSet.pair T x) := nodeLe_pair.mpr ⟨rfl, hyx⟩
  have hyl : Lev (ZFSet.pair T y) δ := lev_pair.mpr hyd
  exact h _ (mem_cut.mpr ⟨pair_mem_nodes.mpr ⟨hT, hy⟩, hyl, _, hd, hle⟩) e he
    (nodeLe_of_level (funs_of_nodes hBn) hd hed hle (hb e he) hyl)

/-- The cut of a finite set of nodes is kept by a condition for which the set is free. -/
theorem keeps_cut (hB : B ∈ fins V) (hδ : δ ∈ aleph1In V) (h : Free B a) :
    cut V B δ ∈ fbr V ∧ Keeps V δ (ZFSet.pair a F) (cut V B δ) := by
  obtain ⟨hBn, hBf⟩ := mem_fins.mp hB
  refine ⟨fbr_of_fins (cut_mem_fins (funs_of_nodes hBn) hBf), fun c hc ↦ ?_, a, F, rfl,
    fun c hc e he hec ↦ ?_⟩
  · obtain ⟨hn, hl, -⟩ := mem_cut.mp hc
    exact isBranch_of_node hδ hn hl
  · obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
    exact h d hd e he (hec.trans hcd)

/-- Entering a dense set of the submodel while keeping branches free. -/
theorem exists_dense_keep (hK : Model V θ K) (hP : conds V ∈ K) (hp : ZFSet.pair a F ∈ conds V)
    (hpK : ZFSet.pair a F ∈ K) (hD : D ∈ K) (hDs : D ⊆ conds V) (hd : (treePoset V).IsDense D)
    (hB : B ∈ fbr V) (hpB : Keeps V (Model.height V K) (ZFSet.pair a F) B) :
    ∃ q ∈ D, q ∈ K ∧ CondLe q (ZFSet.pair a F) ∧ Keeps V (Model.height V K) q B := by
  obtain ⟨hBr, _, _, he, hfr⟩ := hpB
  rw [← (ZFSet.pair_inj.mp he).1] at hfr
  let B₂ := ZFSet.sep (fun d ↦ ∃ T x, d = ZFSet.pair T x ∧ T ∈ K) B
  have hB₂ : B₂ ⊆ B := ZFSet.sep_subset
  obtain ⟨q, hqD, hqK, hqp, hq⟩ := exists_free_extension hK hP hp hpK hD hDs hd
    ((mem_fbr.mp hB).2.subset fun _ h ↦ hB₂ h) (fun d hd ↦ hBr d (hB₂ hd)) (fun T x h ↦ by
      obtain ⟨-, _, _, he, hT⟩ := ZFSet.mem_sep.mp h
      rwa [(ZFSet.pair_inj.mp he).1]) fun a' F' he ↦ by
        rw [← (ZFSet.pair_inj.mp he).1]
        exact hfr.of_subset hB₂
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds (hDs hqD)
  refine ⟨_, hqD, hqK, (le_iff.mp hqp).2.2, hBr, b, G, rfl, fun d hd e he hed ↦ ?_⟩
  have hbK := hK.countable_subset (hK.unpair hqK).1 (pair_mem_conds.mp (hDs hqD)).1.2.2 he
  refine hq b G rfl d ?_ e he hed
  obtain ⟨T, x, rfl, S, y, rfl, rfl, -⟩ := hed
  exact ZFSet.mem_sep.mpr ⟨hd, _, _, rfl, (hK.unpair hbK).1⟩

/-- The height of the union of a countable set of submodels. -/
theorem union_height_mem (hT : IsChain V θ T) : ZFSet.sUnion T ∩ aleph1In V ∈ aleph1In V := by
  have hU := sUnion_mem hT.mem
  have hUc : IsCountableIn V (ZFSet.sUnion T) := isCountableIn_sUnion_of_isCountableIn hT.mem
    hT.countable fun N hN ↦ (hT.model N hN).elem.2.1
  have hδ := inter_mem hU (aleph1In_mem (M := V))
  have ho := isOrdinal_aleph1In (M := V)
  have hs : ZFSet.sUnion T ∩ aleph1In V ⊆ aleph1In V := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hδo : (ZFSet.sUnion T ∩ aleph1In V).IsOrdinal := by
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun x hx y hy ↦ ?_, fun x hx ↦
      ho.mem (hs hx)⟩
    obtain ⟨h, hx1⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨N, hN, h⟩ := ZFSet.mem_sUnion.mp h
    have hm := (hT.model N hN).height_mem
    obtain ⟨hyN, hy1⟩ := ZFSet.mem_inter.mp
      ((ho.mem hm).isTransitive _ (ZFSet.mem_inter.mpr ⟨h, hx1⟩) hy)
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sUnion.mpr ⟨N, hN, hyN⟩, hy1⟩
  refine ((hδo.subset_iff_eq_or_mem ho).mp hs).resolve_left fun he ↦ ?_
  exact not_isCountableIn_aleph1In (M := V) (he ▸ isCountableIn_of_subset hδ hU
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hUc)

/-- **The tree poset is proper for chains of submodels.** -/
theorem exists_chain_generic (hT : IsChain V θ T) (hP : ∀ N ∈ T, conds V ∈ N)
    (hγ : γ ∈ aleph1In V) (hh : ∀ N ∈ T, Model.height V N ⊆ γ)
    (hp : ZFSet.pair a F ∈ conds V) (hpT : ∀ N ∈ T, ZFSet.pair a F ∈ N)
    (hl : ∀ c ∈ a, LevLe c γ) (hB : B ∈ fins V) (hBl : ∀ c ∈ B, Lev c γ) (hBa : Free B a) :
    ∃ b G, ZFSet.pair b G ∈ conds V ∧ CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧
      (∀ c ∈ b, LevLe c γ) ∧ Free B b ∧ ∀ N ∈ T, Gen (conds V) N (ZFSet.pair b G) := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing γ T a F B with
  | ind ρ ih =>
  subst hρ
  -- extending a condition in a member of the chain
  have step (K) (hK : K ∈ T) (a F δ B) (hp : ZFSet.pair a F ∈ conds V)
      (hpK : ZFSet.pair a F ∈ K) (hKδ : Model.height V K ⊆ δ) (hB : B ∈ fbr V)
      (hpB : Keeps V δ (ZFSet.pair a F) B) : ∃ q ∈ conds V, q ∈ K ∧ CondLe q (ZFSet.pair a F) ∧
        Keeps V δ q B ∧ ∀ L ∈ T, L ∈ K → ZFSet.pair a F ∈ L → Gen (conds V) L q := by
    have hm := hT.model K hK
    have hc := hT.coherent K hK
    have hPK := hP K hK
    let T' := ZFSet.sep (fun L ↦ ZFSet.pair a F ∈ L) (T ∩ K)
    have hT'm {L} : L ∈ T' ↔ (L ∈ T ∧ L ∈ K) ∧ ZFSet.pair a F ∈ L := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hT'K : T' ∈ K := hm.sep hc (PureDelta0.mem 1 0) [ZFSet.pair a F] (by simpa using hpK)
      fun _ _ ↦ Iff.rfl
    let X := ZFSet.sep (fun q ↦ ∀ L ∈ T', Gen (conds V) L q) (conds V)
    have hX : X ∈ K := hm.sep hPK (PureDelta0.ball 1 (pureDelta0_gen 3 0 1)) [T', conds V]
      (by simp [hT'K, hPK]) fun _ _ ↦ Iff.rfl
    have hhm := hm.height_mem
    obtain ⟨α, hαK, hα, hαT, hαl⟩ := hm.witness (hm.aleph1 hPK) (P := fun α ↦
        (∀ L ∈ T', ∀ x ∈ L, x ∈ aleph1In V → x ∈ α) ∧ ∀ c ∈ a, LevLe c α)
      ((PureDelta0.ball 1 (.ball 0 ((PureDelta0.mem 0 4).imp (PureDelta0.mem 0 2)))).and
        (.ball 3 (pureDelta0_levLe 0 1))) [T', aleph1In V, a]
      (by simp [hT'K, hm.aleph1 hPK, (hm.unpair hpK).1]) (fun _ _ ↦ Iff.rfl)
      ⟨_, hhm, fun L hL x hx hx1 ↦ ZFSet.mem_inter.mpr
        ⟨hT.subset (hT'm.mp hL).1.1 hK (hT'm.mp hL).1.2 hx, hx1⟩,
          (spread_of_mem hm hPK hp hpK hhm fun _ h ↦ h).2⟩
    have hT' : IsChain V θ T' := (hT.below hK).containing (trans conds_mem hp)
    obtain ⟨q, hqX, hqK, hqp, hqB⟩ := exists_keep hm hpK hKδ hX ZFSet.sep_subset hαK hα hB
      hpB fun s hs hsl hsa ↦ by
        obtain ⟨b, G, h₁, h₂, h₃, h₄, h₅⟩ := ih _ (lt_of_le_of_lt (ZFSet.rank_mono
          fun L hL ↦ (hT'm.mp hL).1.2) (ZFSet.rank_lt_of_mem hK)) hT'
          (fun L hL ↦ hP L (hT'm.mp hL).1.1) hα (fun L hL x hx ↦
            hαT L hL x (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hx).2) hp
          (fun L hL ↦ (hT'm.mp hL).2) hαl hs hsl hsa rfl
        exact ⟨b, G, ZFSet.mem_sep.mpr ⟨h₁, h₅⟩, h₂, h₃, h₄⟩
    exact ⟨q, ZFSet.sep_subset hqX, hqK, hqp, hqB, fun L hL hLK hpL ↦
      (ZFSet.mem_sep.mp hqX).2 L (hT'm.mpr ⟨⟨hL, hLK⟩, hpL⟩)⟩
  by_cases hne : ∃ N, N ∈ T
  swap
  · exact ⟨a, F, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩, hl, hBa,
      fun N hN ↦ (hne ⟨N, hN⟩).elim⟩
  by_cases hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K
  · -- a chain without a last member
    have hU := sUnion_mem hT.mem
    have hUc : IsCountableIn V (ZFSet.sUnion T) := isCountableIn_sUnion_of_isCountableIn hT.mem
      hT.countable fun N hN ↦ (hT.model N hN).elem.2.1
    set δ := ZFSet.sUnion T ∩ aleph1In V with hδd
    have hδ : δ ∈ aleph1In V := union_height_mem hT
    have hKδ {K} (hK : K ∈ T) : Model.height V K ⊆ δ := fun x hx ↦ ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sUnion.mpr ⟨K, hK, (ZFSet.mem_inter.mp hx).1⟩, (ZFSet.mem_inter.mp hx).2⟩
    have hδγ : δ ⊆ γ := fun x hx ↦ by
      obtain ⟨h, hx1⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨N, hN, h⟩ := ZFSet.mem_sUnion.mp h
      exact hh N hN (ZFSet.mem_inter.mpr ⟨h, hx1⟩)
    let A := ZFSet.sep (fun q ↦ ∀ K ∈ T, q ∈ K ∨ Gen (conds V) K q) (conds V ∩ ZFSet.sUnion T)
    have hA : A ∈ V := sep_mem_of_definable (((PureDelta0.ball 1 ((PureDelta0.mem 1 0).or
      (pureDelta0_gen 3 0 1))).toDefinable1 (M := V) [T, conds V]
        (by simp [hT.mem, conds_mem])).of_iff fun _ _ ↦ Iff.rfl) (inter_mem conds_mem hU)
    have hAm {q} : q ∈ A ↔ (q ∈ conds V ∧ ∃ K ∈ T, q ∈ K) ∧
        ∀ K ∈ T, q ∈ K ∨ Gen (conds V) K q := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sUnion]
    obtain ⟨N₀, hN₀⟩ := hne
    obtain ⟨hB₀, hK₀⟩ := keeps_cut (F := F) hB hδ hBa
    obtain ⟨b, G, hq, hqp, hbl, hbf, hbg⟩ := exists_limit hA (fun q hq ↦ (hAm.mp hq).1.1) hU hUc
      (fun a F hp ↦ by
        obtain ⟨⟨hpc, K, hK, hpK⟩, -⟩ := hAm.mp hp
        have hm := hT.model K hK
        have h := pair_mem_conds.mp hpc
        have hs : K ⊆ ZFSet.sUnion T := fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨K, hK, hx⟩
        exact ⟨fun x hx ↦ hs (hm.countable_subset (hm.unpair hpK).1 h.1.2.2 hx),
          fun x hx ↦ hs (hm.countable_subset (hm.unpair hpK).2 h.2.1.2.2 hx)⟩) hδ
      (fun a F hp ↦ by
        obtain ⟨⟨hpc, K, hK, hpK⟩, -⟩ := hAm.mp hp
        exact spread_of_mem (hT.model K hK) (hP K hK) hpc hpK hδ (hKδ hK)) hT.mem hT.countable
      (H := fun K q ↦ Gen (conds V) K q)
      (((pureDelta0_gen 2 0 1).toDefinable2 (M := V) [conds V] (by simp [conds_mem])).of_iff
        fun _ _ ↦ Iff.rfl)
      (fun K hK p hp B hB hpB ↦ by
        obtain ⟨⟨hpc, N, hN, hpN⟩, hpg⟩ := hAm.mp hp
        obtain ⟨L, hL, hKL, hNL⟩ := hT.exists_common hno hK hN
        have hpL := hT.subset hN hL hNL hpN
        obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hpc
        obtain ⟨q, hqc, hqL, hqp, hqB, hqg⟩ := step L hL a F δ B hpc hpL (hKδ hL) hB hpB
        have hg (N) (hN : N ∈ T) (hNL : N ∈ L) : Gen (conds V) N q :=
          (hpg N hN).elim (hqg N hN hNL) fun h ↦ h.mono hqp
        refine ⟨q, hAm.mpr ⟨⟨hqc, L, hL, hqL⟩, fun N hN ↦ ?_⟩, hqp, hqB, hg K hK hKL⟩
        rcases hT.total N hN L hL with h | rfl | h
        exacts [.inr (hg N hN h), .inl hqL, .inl (hT.subset hL hN h hqL)])
      (hAm.mpr ⟨⟨hp, N₀, hN₀, hpT N₀ hN₀⟩, fun K hK ↦ .inl (hpT K hK)⟩) hB₀ hK₀
    exact ⟨b, G, hq, hqp, fun c hc ↦ (hbl c hc).mono hδγ, free_of_cut hB hBl hδ hδγ hbl hbf,
      fun N hN ↦ by
        obtain ⟨q, -, hqq, hg⟩ := hbg N hN
        exact hg.mono hqq⟩
  · -- a chain with a last member
    push Not at hno
    obtain ⟨K, hK, hmax⟩ := hno
    have hm := hT.model K hK
    have hPK := hP K hK
    have hδ := hm.height_mem
    obtain ⟨hB₀, hK₀⟩ := keeps_cut (F := F) hB hδ hBa
    obtain ⟨p, hpc, hpK, hpp, hpB, hpg⟩ := step K hK a F _ _ hp (hpT K hK) (fun _ h ↦ h) hB₀ hK₀
    obtain ⟨b, G, hq, hqp, hbl, hbf, hbg⟩ := exists_limit (A := conds V ∩ K) (U := K) (W := K)
      (inter_mem conds_mem hm.elem.1) (fun q hq ↦ (ZFSet.mem_inter.mp hq).1) hm.elem.1 hm.elem.2.1
      (fun a F hp ↦ by
        obtain ⟨hpc, hpK⟩ := ZFSet.mem_inter.mp hp
        have h := pair_mem_conds.mp hpc
        exact ⟨hm.countable_subset (hm.unpair hpK).1 h.1.2.2,
          hm.countable_subset (hm.unpair hpK).2 h.2.1.2.2⟩) hδ
      (fun a F hp ↦ spread_of_mem hm hPK (ZFSet.mem_inter.mp hp).1 (ZFSet.mem_inter.mp hp).2 hδ
        fun _ h ↦ h) hm.elem.1 hm.elem.2.1
      (H := fun D q ↦ (∀ x ∈ D, x ∈ conds V) → (∀ x ∈ conds V, ∃ d ∈ D, CondLe d x) → q ∈ D)
      ((((PureDelta0.ball 0 (PureDelta0.mem 0 3)).imp ((PureDelta0.ball 2 (.bex 1
        (pureDelta0_condLe 0 1))).imp (PureDelta0.mem 1 0))).toDefinable2 (M := V) [conds V]
          (by simp [conds_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (fun D hD p hp B hB hpB ↦ by
        obtain ⟨hpc, hpK⟩ := ZFSet.mem_inter.mp hp
        obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hpc
        by_cases hd : (∀ x ∈ D, x ∈ conds V) ∧ ∀ x ∈ conds V, ∃ d ∈ D, CondLe d x
        · obtain ⟨q, hqD, hqK, hqp, hqB⟩ := exists_dense_keep hm hPK hpc hpK hD
            (fun x hx ↦ hd.1 x hx) (fun x hx ↦ by
              obtain ⟨d, hdD, hdx⟩ := hd.2 x hx
              exact ⟨d, hdD, le_iff.mpr ⟨hd.1 d hdD, hx, hdx⟩⟩) hB hpB
          exact ⟨q, ZFSet.mem_inter.mpr ⟨hd.1 q hqD, hqK⟩, hqp, hqB, fun _ _ ↦ hqD⟩
        · exact ⟨_, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩, hpB,
            fun h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩)
      (ZFSet.mem_inter.mpr ⟨hpc, hpK⟩) hB₀ hpB
    refine ⟨b, G, hq, hqp.trans hpp, fun c hc ↦ (hbl c hc).mono (hh K hK),
      free_of_cut hB hBl hδ (hh K hK) hbl hbf, fun N hN ↦ ?_⟩
    rcases hT.total N hN K hK with h | rfl | h
    · exact (hpg N hN h (hpT N hN)).mono hqp
    · intro D hD hDs hd r hr hrq
      obtain ⟨q, hqA, hqq, hqD⟩ := hbg D hD
      exact ⟨q, hqD hDs hd, (ZFSet.mem_inter.mp hqA).2, r, hr,
        ⟨_, _, (exists_of_mem_conds hr).choose_spec.choose_spec, by
          obtain ⟨b', G', h⟩ := exists_of_mem_conds hr
          exact ⟨_, _, (exists_of_mem_conds hr).choose_spec.choose_spec, fun _ h ↦ h,
            fun _ h ↦ h⟩⟩, hrq.trans hqq⟩
    · exact (hmax N hN h).elim

end TopologyByExample.Forcing.NoNewReals
