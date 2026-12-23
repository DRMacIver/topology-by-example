/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.TreeChain
public import TopologyByExample.Wip.EightModels.Mixed.Fusion

/-!
# Master conditions for towers

Let `Q` be a thin ccc poset. A condition `q` of the poset of targets is a master for the submodel
`K` if every dense set `E ∈ K` of pairs of a condition of the poset of targets and a condition of
`Q` is met inside `K` by `(q, u)`, for every `u ∈ Q`, after a strengthening of `u` alone. We show
that a condition in all members of an internal chain of countable elementary submodels has an
extension which is a master for all members of the chain, and which keeps a given finite set of
nodes free. For one submodel there is a generic sequence in the submodel which also respects
countably many further tasks.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset NoNewReals

/-- The set `E` consists of pairs from `C` and `P`, and is dense in the product. -/
def DenseIn (C P L E : ZFSet.{u}) : Prop :=
  (∀ e ∈ E, ∃ r w, e = ZFSet.pair r w ∧ r ∈ C ∧ w ∈ P) ∧ ∀ r ∈ C, ∀ w ∈ P, ∃ e ∈ E, ∃ r' w',
    e = ZFSet.pair r' w' ∧ CondLe r' r ∧ ZFSet.pair w' w ∈ L

/-- The condition `q` is a master for the submodel `K`, together with every element of `P`. -/
def IsMaster (C P L K q : ZFSet.{u}) : Prop :=
  ∀ E ∈ K, DenseIn C P L E → ∀ u ∈ P, ∃ v ∈ P, ZFSet.pair v u ∈ L ∧ ∃ e ∈ E, e ∈ K ∧ ∃ r w,
    e = ZFSet.pair r w ∧ CondLe q r ∧ ZFSet.pair v w ∈ L

/-- The relation `DenseIn` is bounded. -/
theorem pureDelta0_denseIn (C P L E : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ DenseIn (ρ C) (ρ P) (ρ L) (ρ E)) :=
  ((PureDelta0.ball E (.bex_pair 0 ((PureDelta0.mem 1 (C + 3)).and (PureDelta0.mem 0 (P + 3))))).and
    (PureDelta0.ball C (.ball (P + 1) (.bex (E + 2) (.bex_pair 0 ((pureDelta0_condLe 1 4).and
      (PureDelta0.pair_mem 0 3 (L + 5)))))))).of_iff fun _ ↦ Iff.rfl

/-- Being a master is a bounded relation. -/
theorem pureDelta0_isMaster (C P L K q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsMaster (ρ C) (ρ P) (ρ L) (ρ K) (ρ q)) :=
  (PureDelta0.ball K ((pureDelta0_denseIn (C + 1) (P + 1) (L + 1) 0).imp (.ball (P + 1)
    (.bex (P + 2) ((PureDelta0.pair_mem 0 1 (L + 3)).and (.bex 2 ((PureDelta0.mem 0 (K + 4)).and
      (.bex_pair 0 ((pureDelta0_condLe (q + 6) 1).and
        (PureDelta0.pair_mem 3 0 (L + 6))))))))))).of_iff fun _ ↦ Iff.rfl

/-- Being a master passes to stronger conditions. -/
theorem IsMaster.mono {C P L K p q : ZFSet.{u}} (h : IsMaster C P L K q) (hp : CondLe p q) :
    IsMaster C P L K p := fun E hE hd u hu ↦ by
  obtain ⟨v, hv, hvu, e, he, heK, r, w, h₁, h₂, h₃⟩ := h E hE hd u hu
  exact ⟨v, hv, hvu, e, he, heK, r, w, h₁, hp.trans h₂, h₃⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {A B C D E F K N T X a b h p q s u v w x y γ δ θ 𝒴 𝓗 : ZFSet.{u}}

/-- A condition has room for its promises at every height not below that of a submodel containing
it, and all its nodes are below that height. -/
theorem room_of_mem (hK : Model V θ K) (hH : Has V Q K) (hp : ZFSet.pair a F ∈ conds V Q)
    (hpK : ZFSet.pair a F ∈ K) (hδ : δ ∈ aleph1In V) (hKδ : Model.height V K ⊆ δ) :
    Room Q.P Q.le (tfins V Q) a F δ ∧ ∀ c ∈ a, LevLe c δ := by
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  obtain ⟨-, ⟨-, hFp, hFc⟩, -, -, hsp⟩ := pair_mem_conds.mp hp
  obtain ⟨α, hαK, hα, hl, hs⟩ := hK.witness (hK.aleph1 hpK)
    ((PureDelta0.ball 1 (pureDelta0_levLe 0 1)).and (pureDelta0_room 3 4 5 1 2 0))
    [a, F, Q.P, Q.le, tfins V Q] (by simp [haK, hFK, hH.carrier, hH.le, hH.fins])
    (fun _ _ ↦ Iff.rfl) hsp
  have hαδ : α ⊆ δ := (isOrdinal_aleph1In.mem hδ).isTransitive _ (hKδ (mem_height hαK hα))
  exact ⟨(show Room Q.P Q.le (tfins V Q) a F α from hs).raise hFp hl hδ hαδ,
    fun c hc ↦ (hl c hc).mono hαδ⟩

/-- **Extending a condition into a submodel.** If the condition `p ∈ K` has extensions in `X`
keeping any finite set of nodes free, for `X ∈ K`, then it has one in `K` for which given
branches remain free. -/
theorem exists_keep (hK : Model V θ K)
    (hpK : ZFSet.pair a F ∈ K) (hKδ : Model.height V K ⊆ δ) (hX : X ∈ K) (hXs : X ⊆ conds V Q)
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

/-- Entering a dense set of pairs of the submodel while keeping branches free. -/
theorem exists_dense_keep (hQ : HasCCC V Q) (hK : Model V θ K) (hH : Has V Q K)
    (hh : IsFilt Q K h) (hp : ZFSet.pair a F ∈ conds V Q) (hpK : ZFSet.pair a F ∈ K) (hE : E ∈ K)
    (hd : DenseIn (conds V Q) Q.P Q.le E) (hB : B ∈ fbr V)
    (hpB : Keeps V (Model.height V K) (ZFSet.pair a F) B) : ∃ q ∈ conds V Q, q ∈ K ∧
      CondLe q (ZFSet.pair a F) ∧ Keeps V (Model.height V K) q B ∧ ∃ v ∈ h, ZFSet.pair q v ∈ E := by
  obtain ⟨hBr, _, _, he, hfr⟩ := hpB
  rw [← (ZFSet.pair_inj.mp he).1] at hfr
  let B₂ := ZFSet.sep (fun d ↦ ∃ T x, d = ZFSet.pair T x ∧ T ∈ targets V Q ∧ T ∈ K) B
  have hB₂ : B₂ ⊆ B := ZFSet.sep_subset
  obtain ⟨q, v, hqE, hqK, hvh, hqp, hq⟩ := exists_free_extension hQ hK hH hh hp hpK hE
    (fun e he ↦ by
      obtain ⟨r, w, rfl, h⟩ := hd.1 e he
      exact ZFSet.pair_mem_prod.mpr h) (fun r hr w hw ↦ by
        obtain ⟨_, he, r', w', rfl, h⟩ := hd.2 r hr w hw
        exact ⟨r', w', he, h⟩)
    ((mem_fbr.mp hB).2.subset fun _ h ↦ hB₂ h) (fun d hd ↦ hBr d (hB₂ hd)) (fun T x h ↦ by
      obtain ⟨-, _, _, he, hT⟩ := ZFSet.mem_sep.mp h
      rwa [(ZFSet.pair_inj.mp he).1]) fun a' F' he ↦ by
        rw [← (ZFSet.pair_inj.mp he).1]
        exact hfr.of_subset hB₂
  obtain ⟨_, _, he, hqc, -⟩ := hd.1 _ hqE
  rw [← (ZFSet.pair_inj.mp he).1] at hqc
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hqc
  refine ⟨_, hqc, hqK, hqp, ⟨hBr, b, G, rfl, fun d hd e he hed ↦ ?_⟩, v, hvh, hqE⟩
  have hb := pair_mem_conds.mp hqc
  have hbK := hK.countable_subset (hK.unpair hqK).1 hb.1.2.2 he
  refine hq b G rfl d ?_ e he hed
  obtain ⟨T, x, rfl, S, y, rfl, rfl, -⟩ := hed
  exact ZFSet.mem_sep.mpr ⟨hd, _, _, rfl, (pair_mem_tnodes.mp (hb.1.2.1 he)).1, (hK.unpair hbK).1⟩

/-- **A sequence for countably many tasks in one submodel.** Given countably many generic filters
over `K`, and countably many tasks each asking for members of a set `Y` of finite sets of
branches when the condition contains the promise `Z`, there is a descending sequence in `K` which
meets all dense sets of pairs in `K` through each filter, and which satisfies all the tasks. -/
theorem exists_uniform_run (hQ : HasCCC V Q) (hK : Model V θ K) (hH : Has V Q K)
    (h𝓗 : 𝓗 ∈ V) (h𝓗c : IsCountableIn V 𝓗) (hfil : ∀ h ∈ 𝓗, IsFilt Q K h)
    (h𝒴 : 𝒴 ∈ V) (h𝒴c : IsCountableIn V 𝒴)
    (htask : ∀ w ∈ 𝒴, ∃ Z Y, w = ZFSet.pair Z Y ∧ ∀ a F, ZFSet.pair a F ∈ conds V Q →
      ZFSet.pair a F ∈ K → Z ∈ F → ∀ B ∈ fbr V, Keeps V (Model.height V K) (ZFSet.pair a F) B →
        ∃ s ∈ Y, s ∈ fbr V ∧ Keeps V (Model.height V K) (ZFSet.pair a F) s ∧ ∀ c ∈ s, c ∉ B)
    (hp : p ∈ conds V Q) (hpK : p ∈ K) (hB : B ∈ fbr V) (hpB : Keeps V (Model.height V K) p B) :
    ∃ R ∈ V, ∃ a F : ℕ → ZFSet.{u}, (∀ x, x ∈ R ↔ ∃ n, x = ZFSet.pair (a n) (F n)) ∧
      (∀ n, ZFSet.pair (a n) (F n) ∈ conds V Q ∧ ZFSet.pair (a n) (F n) ∈ K) ∧
      p = ZFSet.pair (a 0) (F 0) ∧ (∀ n, a n ⊆ a (n + 1)) ∧ (∀ n, F n ⊆ F (n + 1)) ∧
      (∀ n, Free B (a n)) ∧
      (∀ E ∈ K, DenseIn (conds V Q) Q.P Q.le E → ∀ h ∈ 𝓗, ∃ n, ∃ v ∈ h,
        ZFSet.pair (ZFSet.pair (a n) (F n)) v ∈ E) ∧
      ∀ Z Y, ZFSet.pair Z Y ∈ 𝒴 → ∀ n, Z ∈ F n → ∀ E : ZFSet.{u}, Set.Finite {x | x ∈ E} →
        ∃ s ∈ Y, (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m) := by
  have hKV := hK.elem.1
  let H (w q : ZFSet.{u}) : Prop := ∃ E h, w = ZFSet.pair E h ∧
    (DenseIn (conds V Q) Q.P Q.le E → ∃ v ∈ h, ZFSet.pair q v ∈ E)
  have hHd : Definable2 V H := ((PureDelta0.bex_pair 0 ((pureDelta0_denseIn 4 5 6 1).imp
    (.bex 0 (PureDelta0.pair_mem 4 0 2)))).toDefinable2 (M := V) [conds V Q, Q.P, Q.le]
      (by simp [conds_mem, Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨R, hR, a, F, hr, hrA, h0, ha, hF, hfr, hw, hgood⟩ := exists_good_run
    (inter_mem (conds_mem (Q := Q)) hKV)
    (fun p hp ↦ exists_of_mem_conds (ZFSet.mem_inter.mp hp).1) (trans aleph1In_mem hK.height_mem)
    (prod_mem hKV h𝓗) (isCountableIn_prod hKV h𝓗 hK.elem.2.1 h𝓗c) h𝒴 h𝒴c hHd (fun w hw p hp B hB
      hpB ↦ by
        obtain ⟨E, hE, h, hh, rfl⟩ := ZFSet.mem_prod.mp hw
        obtain ⟨hpc, hpK⟩ := ZFSet.mem_inter.mp hp
        obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hpc
        by_cases hd : DenseIn (conds V Q) Q.P Q.le E
        · obtain ⟨q, hq, hqK, hqp, hqB, hqE⟩ := exists_dense_keep hQ hK hH (hfil h hh) hpc hpK hE
            hd hB hpB
          exact ⟨q, ZFSet.mem_inter.mpr ⟨hq, hqK⟩, hqp, hqB, E, h, rfl, fun _ ↦ hqE⟩
        · exact ⟨_, hp, condLe_refl hpc, hpB, E, h, rfl, fun h ↦ (hd h).elim⟩)
    (fun w hw ↦ by
      obtain ⟨Z, Y, rfl, h⟩ := htask w hw
      exact ⟨Z, Y, rfl, fun a F hp ↦ h a F (ZFSet.mem_inter.mp hp).1 (ZFSet.mem_inter.mp hp).2⟩)
    (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) hB hpB
  refine ⟨R, hR, a, F, hr, fun n ↦ ZFSet.mem_inter.mp (hrA n), h0, ha, hF, hfr,
    fun E hE hd h hh ↦ ?_, hgood⟩
  obtain ⟨n, _, _, he, hn⟩ := hw _ (ZFSet.pair_mem_prod.mpr ⟨hE, hh⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨n, hn hd⟩

/-- **Masters for chains.** A condition in all members of a chain of submodels has an extension
which is a master for all of them and keeps a given finite set of nodes free. -/
theorem exists_chain_master (hQ : HasCCC V Q) (hQt : Thin V Q) (hT : IsChain V θ T)
    (hH : ∀ N ∈ T, Has V Q N) (hP : ∀ N ∈ T, conds V Q ∈ N)
    (hγ : γ ∈ aleph1In V) (hh : ∀ N ∈ T, Model.height V N ⊆ γ)
    (hp : ZFSet.pair a F ∈ conds V Q) (hpT : ∀ N ∈ T, ZFSet.pair a F ∈ N)
    (hl : ∀ c ∈ a, LevLe c γ) (hB : B ∈ fins V) (hBl : ∀ c ∈ B, Lev c γ) (hBa : Free B a) :
    ∃ b G, ZFSet.pair b G ∈ conds V Q ∧ CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧
      (∀ c ∈ b, LevLe c γ) ∧ Free B b ∧
        ∀ N ∈ T, IsMaster (conds V Q) Q.P Q.le N (ZFSet.pair b G) := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing γ T a F B with
  | ind ρ ih =>
  subst hρ
  -- extending a condition in a member of the chain
  have step (K) (hK : K ∈ T) (a F δ B) (hp : ZFSet.pair a F ∈ conds V Q)
      (hpK : ZFSet.pair a F ∈ K) (hKδ : Model.height V K ⊆ δ) (hB : B ∈ fbr V)
      (hpB : Keeps V δ (ZFSet.pair a F) B) : ∃ q ∈ conds V Q, q ∈ K ∧ CondLe q (ZFSet.pair a F) ∧
        Keeps V δ q B ∧ ∀ L ∈ T, L ∈ K → ZFSet.pair a F ∈ L →
          IsMaster (conds V Q) Q.P Q.le L q := by
    have hm := hT.model K hK
    have hc := hT.coherent K hK
    have hPK := hP K hK
    let T' := ZFSet.sep (fun L ↦ ZFSet.pair a F ∈ L) (T ∩ K)
    have hT'm {L} : L ∈ T' ↔ (L ∈ T ∧ L ∈ K) ∧ ZFSet.pair a F ∈ L := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hT'K : T' ∈ K := hm.sep hc (PureDelta0.mem 1 0) [ZFSet.pair a F] (by simpa using hpK)
      fun _ _ ↦ Iff.rfl
    let X := ZFSet.sep (fun q ↦ ∀ L ∈ T', IsMaster (conds V Q) Q.P Q.le L q) (conds V Q)
    have hX : X ∈ K := hm.sep hPK (PureDelta0.ball 1 (pureDelta0_isMaster 3 4 5 0 1))
      [T', conds V Q, Q.P, Q.le] (by simp [hT'K, hPK, (hH K hK).carrier, (hH K hK).le])
        fun _ _ ↦ Iff.rfl
    have hhm := hm.height_mem
    obtain ⟨α, hαK, hα, hαT, hαl⟩ := hm.witness (hm.aleph1 hPK) (P := fun α ↦
        (∀ L ∈ T', ∀ x ∈ L, x ∈ aleph1In V → x ∈ α) ∧ ∀ c ∈ a, LevLe c α)
      ((PureDelta0.ball 1 (.ball 0 ((PureDelta0.mem 0 4).imp (PureDelta0.mem 0 2)))).and
        (.ball 3 (pureDelta0_levLe 0 1))) [T', aleph1In V, a]
      (by simp [hT'K, hm.aleph1 hPK, (hm.unpair hpK).1]) (fun _ _ ↦ Iff.rfl)
      ⟨_, hhm, fun L hL x hx hx1 ↦ ZFSet.mem_inter.mpr
        ⟨hT.subset (hT'm.mp hL).1.1 hK (hT'm.mp hL).1.2 hx, hx1⟩,
          (room_of_mem hm (hH K hK) hp hpK hhm fun _ h ↦ h).2⟩
    have hT' : IsChain V θ T' := (hT.below hK).containing (trans conds_mem hp)
    obtain ⟨q, hqX, hqK, hqp, hqB⟩ := exists_keep hm hpK hKδ hX ZFSet.sep_subset hαK hα hB
      hpB fun s hs hsl hsa ↦ by
        obtain ⟨b, G, h₁, h₂, h₃, h₄, h₅⟩ := ih _ (lt_of_le_of_lt (ZFSet.rank_mono
          fun L hL ↦ (hT'm.mp hL).1.2) (ZFSet.rank_lt_of_mem hK)) hT'
          (fun L hL ↦ hH L (hT'm.mp hL).1.1)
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
    let A := ZFSet.sep (fun q ↦ ∀ K ∈ T, q ∈ K ∨ IsMaster (conds V Q) Q.P Q.le K q)
      (conds V Q ∩ ZFSet.sUnion T)
    have hA : A ∈ V := sep_mem_of_definable (((PureDelta0.ball 1 ((PureDelta0.mem 1 0).or
      (pureDelta0_isMaster 3 4 5 0 1))).toDefinable1 (M := V) [T, conds V Q, Q.P, Q.le]
        (by simp [hT.mem, conds_mem, Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl)
          (inter_mem conds_mem hU)
    have hAm {q} : q ∈ A ↔ (q ∈ conds V Q ∧ ∃ K ∈ T, q ∈ K) ∧
        ∀ K ∈ T, q ∈ K ∨ IsMaster (conds V Q) Q.P Q.le K q := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sUnion]
    obtain ⟨N₀, hN₀⟩ := hne
    obtain ⟨hB₀, hK₀⟩ := keeps_cut (F := F) hB hδ hBa
    obtain ⟨b, G, hq, hqp, hbl, hbf, hbg⟩ := exists_limit hQt hA (fun q hq ↦ (hAm.mp hq).1.1) hU hUc
      (fun a F hp ↦ by
        obtain ⟨⟨hpc, K, hK, hpK⟩, -⟩ := hAm.mp hp
        have hm := hT.model K hK
        have h := pair_mem_conds.mp hpc
        have hs : K ⊆ ZFSet.sUnion T := fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨K, hK, hx⟩
        exact ⟨hs hpK, fun x hx ↦ hs (hm.countable_subset (hm.unpair hpK).1 h.1.2.2 hx),
          fun x hx ↦ hs (hm.countable_subset (hm.unpair hpK).2 h.2.1.2.2 hx)⟩) hδ
      (fun a F hp ↦ by
        obtain ⟨⟨hpc, K, hK, hpK⟩, -⟩ := hAm.mp hp
        exact room_of_mem (hT.model K hK) (hH K hK) hpc hpK hδ (hKδ hK)) hT.mem hT.countable
      (H := fun K q ↦ IsMaster (conds V Q) Q.P Q.le K q)
      (((pureDelta0_isMaster 2 3 4 0 1).toDefinable2 (M := V) [conds V Q, Q.P, Q.le]
        (by simp [conds_mem, Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (fun K hK p hp B hB hpB ↦ by
        obtain ⟨⟨hpc, N, hN, hpN⟩, hpg⟩ := hAm.mp hp
        obtain ⟨L, hL, hKL, hNL⟩ := hT.exists_common hno hK hN
        have hpL := hT.subset hN hL hNL hpN
        obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hpc
        obtain ⟨q, hqc, hqL, hqp, hqB, hqg⟩ := step L hL a F δ B hpc hpL (hKδ hL) hB hpB
        have hg (N) (hN : N ∈ T) (hNL : N ∈ L) : IsMaster (conds V Q) Q.P Q.le N q :=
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
    obtain ⟨𝓗, h𝓗, h𝓗c, hfil, hth⟩ := hQt θ K hm (hH K hK).carrier (hH K hK).le
    have hKV := hm.elem.1
    obtain ⟨b, G, hq, hqp, hbl, hbf, hbg⟩ := exists_limit hQt (A := conds V Q ∩ K) (U := K)
      (W := ZFSet.prod K 𝓗) (inter_mem conds_mem hKV) (fun q hq ↦ (ZFSet.mem_inter.mp hq).1) hKV
      hm.elem.2.1 (fun a F hp ↦ by
        obtain ⟨hpc, hpK⟩ := ZFSet.mem_inter.mp hp
        have h := pair_mem_conds.mp hpc
        exact ⟨hpK, hm.countable_subset (hm.unpair hpK).1 h.1.2.2,
          hm.countable_subset (hm.unpair hpK).2 h.2.1.2.2⟩) hδ
      (fun a F hp ↦ room_of_mem hm (hH K hK) (ZFSet.mem_inter.mp hp).1 (ZFSet.mem_inter.mp hp).2
        hδ fun _ h ↦ h) (prod_mem hKV h𝓗) (isCountableIn_prod hKV h𝓗 hm.elem.2.1 h𝓗c)
      (H := fun w q ↦ ∃ E h, w = ZFSet.pair E h ∧ (DenseIn (conds V Q) Q.P Q.le E →
        ∃ v ∈ h, ZFSet.pair q v ∈ E))
      (((PureDelta0.bex_pair 0 ((pureDelta0_denseIn 4 5 6 1).imp
        (.bex 0 (PureDelta0.pair_mem 4 0 2)))).toDefinable2 (M := V) [conds V Q, Q.P, Q.le]
          (by simp [conds_mem, Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (fun w hw p hp B hB hpB ↦ by
        obtain ⟨E, hE, h, hh, rfl⟩ := ZFSet.mem_prod.mp hw
        obtain ⟨hpc, hpK⟩ := ZFSet.mem_inter.mp hp
        obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hpc
        by_cases hd : DenseIn (conds V Q) Q.P Q.le E
        · obtain ⟨q, hq, hqK, hqp, hqB, hqE⟩ := exists_dense_keep hQ hm (hH K hK) (hfil h hh) hpc
            hpK hE hd hB hpB
          exact ⟨q, ZFSet.mem_inter.mpr ⟨hq, hqK⟩, hqp, hqB, E, h, rfl, fun _ ↦ hqE⟩
        · exact ⟨_, hp, condLe_refl hpc, hpB, E, h, rfl, fun h ↦ (hd h).elim⟩)
      (ZFSet.mem_inter.mpr ⟨hpc, hpK⟩) hB₀ hpB
    refine ⟨b, G, hq, hqp.trans hpp, fun c hc ↦ (hbl c hc).mono (hh K hK),
      free_of_cut hB hBl hδ (hh K hK) hbl hbf, fun N hN ↦ ?_⟩
    rcases hT.total N hN K hK with h | rfl | h
    · exact (hpg N hN h (hpT N hN)).mono hqp
    · intro E hE hd u hu
      obtain ⟨v, hvu, h, hh, hhv⟩ := hth u hu
      obtain ⟨q, hqA, hqq, _, _, he, hqE⟩ := hbg _ (ZFSet.pair_mem_prod.mpr ⟨hE, hh⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨w, hw, hqw⟩ := hqE hd
      obtain ⟨⟨-, hwN⟩, hvw⟩ := (hhv w).mp hw
      exact ⟨v, hvu.mem_left, hvu, _, hqw, hm.pair (ZFSet.mem_inter.mp hqA).2 hwN, q, w, rfl, hqq,
        hvw⟩
    · exact (hmax N hN h).elim

end TopologyByExample.Forcing.EightModels.Mixed
