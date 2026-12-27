/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.TreePoset.Main
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Model.DependentChoice

/-!
# The steps of the fusion

Let `P` be a poset of conditions which is closed under the operations below. A stage over a
countable elementary submodel `K` of height `δ` is a condition `p ∈ K` in `P` together with a
finite set of branches of length `δ`, of trees in `K`, which are free for `p`. The main lemma
extends the condition into a given dense set. For an isomorphism `j` of `K` with another submodel
and a promise `Z` of `p`, we can add branches which, moved along `j`, form a member of `j Z` of
height `δ` disjoint from the images of the earlier branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h j T S x y c d s a b α β γ δ F G p q z w v A B C D W Z : ZFSet.{u}}
  {P : ForcingPoset V}

/-- The node or branch `c` is obtained from `d` by moving the tree along `j`. -/
def Lift (j d c : ZFSet.{u}) : Prop :=
  ∃ T x, d = ZFSet.pair T x ∧ ∃ S y, c = ZFSet.pair S y ∧ x = y ∧ ZFSet.pair T S ∈ j

/-- Some member of `j Z` of height `δ` consists of images of elements of `C`, none of which is
the image of an element of `B`. -/
def NewLift (δ j Z B C : ZFSet.{u}) : Prop :=
  ∃ Y W, ZFSet.pair Y W ∈ j ∧ Y = Z ∧ ∃ z ∈ W, ∃ β s, z = ZFSet.pair β s ∧ β = δ ∧
    ∀ c ∈ s, (∃ d ∈ C, Lift j d c) ∧ ∀ d ∈ B, ¬ Lift j d c

/-- The relation `Lift` is bounded. -/
theorem pureDelta0_lift (j d c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Lift (ρ j) (ρ d) (ρ c)) :=
  (PureDelta0.bex_pair d (PureDelta0.bex_pair (c + 2) ((PureDelta0.eq 2 0).and
    (PureDelta0.pair_mem 3 1 (j + 4))))).of_iff fun _ ↦ Iff.rfl

/-- The relation `NewLift` is bounded. -/
theorem pureDelta0_newLift (δ j Z B C : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    NewLift (ρ δ) (ρ j) (ρ Z) (ρ B) (ρ C)) :=
  (PureDelta0.bex_pair_mem j ((PureDelta0.eq 1 (Z + 2)).and (PureDelta0.bex 0
    (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (δ + 5)).and (PureDelta0.ball 0
      ((PureDelta0.bex (C + 6) (pureDelta0_lift (j + 7) 0 1)).and
        (PureDelta0.ball (B + 6) (pureDelta0_lift (j + 7) 0 1).not)))))))).of_iff fun _ ↦ Iff.rfl

/-- `NewLift` is antitone in the old branches and monotone in the new ones. -/
theorem NewLift.mono (h : NewLift δ j Z B C) (hB : D ⊆ B) (hC : C ⊆ A) : NewLift δ j Z D A := by
  obtain ⟨Y, W, hj, he, z, hz, β, s, hz', hβ, hs⟩ := h
  refine ⟨Y, W, hj, he, z, hz, β, s, hz', hβ, fun c hc ↦ ?_⟩
  obtain ⟨⟨d, hd, hdc⟩, hn⟩ := hs c hc
  exact ⟨⟨d, hC hd, hdc⟩, fun d hd ↦ hn d (hB hd)⟩

/-- `Lift` along an isomorphism moves the tree and keeps the branch. -/
theorem lift_iff (H : IsoPair V θ K₁ K₂ h) : Lift h d c ↔
    ∃ T x, d = ZFSet.pair T x ∧ T ∈ K₁ ∧ c = ZFSet.pair (apply h T) x := by
  constructor
  · rintro ⟨T, x, rfl, S, y, rfl, rfl, hj⟩
    obtain ⟨hT, rfl⟩ := H.pair_mem_iff.mp hj
    exact ⟨T, x, rfl, hT, rfl⟩
  · rintro ⟨T, x, rfl, hT, rfl⟩
    exact ⟨T, x, rfl, _, x, rfl, rfl, H.pair_mem hT⟩

/-- The meaning of `NewLift` for an isomorphism of submodels. -/
theorem newLift_iff (H : IsoPair V θ K₁ K₂ h) : NewLift δ h Z B C ↔ Z ∈ K₁ ∧
    ∃ s, ZFSet.pair δ s ∈ apply h Z ∧
      ∀ c ∈ s, (∃ d ∈ C, Lift h d c) ∧ ∀ d ∈ B, ¬ Lift h d c := by
  constructor
  · rintro ⟨Y, W, hj, rfl, z, hz, β, s, rfl, rfl, hs⟩
    obtain ⟨hZ, rfl⟩ := H.pair_mem_iff.mp hj
    exact ⟨hZ, s, hz, hs⟩
  · rintro ⟨hZ, s, hz, hs⟩
    exact ⟨Z, _, H.pair_mem hZ, rfl, _, hz, δ, s, rfl, rfl, hs⟩

variable (P) in
/-- The stages of the fusion. -/
def stages (K δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p B ↦ (∀ d ∈ B, IsBranch V δ d) ∧
    ∃ a F, p = ZFSet.pair a F ∧ Free B a) (P.P ∩ K)
      (finSubsetsIn V (ZFSet.prod K (binPairs V)))

/-- The branch condition is bounded, with the set of trees as a parameter. -/
theorem pureDelta0_isBranch (t δ c : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ T x, ρ c = ZFSet.pair T x ∧ T ∈ ρ t ∧ IsFunction x ∧ dom x = ρ δ ∧
      ∀ γ ∈ ρ δ, ∃ y ∈ T, dom y = γ ∧ y ⊆ x) :=
  .bex_pair c ((PureDelta0.mem 1 (t + 2)).and ((pureDelta0_isFunction 0).and
    ((pureDelta0_dom_eq 0 (δ + 2)).and (.ball (δ + 2) (.bex 2
      ((pureDelta0_dom_eq 0 1).and (PureDelta0.subset 0 2)))))))

/-- The defining property of the stages of the construction. -/
theorem mem_stages (hK : K ∈ V) : ZFSet.pair (ZFSet.pair a F) B ∈ stages P K δ ↔
    (ZFSet.pair a F ∈ P.P ∧ ZFSet.pair a F ∈ K) ∧
      (B ⊆ ZFSet.prod K (binPairs V) ∧ Set.Finite {x | x ∈ B}) ∧
      (∀ d ∈ B, IsBranch V δ d) ∧ Free B a := by
  rw [stages, pair_mem_pairSep, ZFSet.mem_inter, mem_finSubsetsIn_iff (prod_mem hK binPairs_mem)]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    ⟨?_, fun h ↦ ⟨a, F, rfl, h⟩⟩
  rintro ⟨_, _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- A stage consists of a condition and a set of branches. -/
theorem exists_of_mem_stages (hx : x ∈ stages P K δ) :
    ∃ a F B, x = ZFSet.pair (ZFSet.pair a F) B := by
  obtain ⟨_, -, B, -, rfl, -, a, F, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
  exact ⟨a, F, B, rfl⟩

/-- The set of stages is in the model. -/
theorem stages_mem (hK : K ∈ V) (hδ : δ ∈ V) : stages P K δ ∈ V := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ d ∈ ρ 1, ∃ T x, d = ZFSet.pair T x ∧ T ∈ ρ 2 ∧
      IsFunction x ∧ dom x = ρ 3 ∧ ∀ γ ∈ ρ 3, ∃ y ∈ T, dom y = γ ∧ y ⊆ x) ∧
      ∃ a F, ρ 0 = ZFSet.pair a F ∧ Free (ρ 1) a) :=
    (PureDelta0.ball 1 (pureDelta0_isBranch 3 4 0)).and (.bex_pair 0 (pureDelta0_free 3 1))
  refine pairSep_mem ((hR.toDefinable2 (M := V) [trees V, δ] (by
    simp [trees_mem, hδ])).of_iff fun _ _ ↦ Iff.rfl) (inter_mem P.P_mem hK)
      (finSubsetsIn_mem (prod_mem hK binPairs_mem))

/-- Extending the condition of a stage into a dense set. -/
theorem Fusable.exists_dense_step (hfu : Fusable P) (hK : Model V θ K) (hP : nodes V ∈ K)
    (hs : ZFSet.pair (ZFSet.pair a F) B ∈ stages P K (Model.height V K)) (hD : D ∈ K)
    (hDs : D ⊆ P.P) (hd : P.IsDense D) :
    ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages P K (Model.height V K) ∧
      CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ ZFSet.pair b G ∈ D := by
  obtain ⟨⟨hp, hpK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages hK.elem.1).mp hs
  obtain ⟨q, hqD, hqK, hqp, hq⟩ := hfu.exists_free_extension hK hP hp hpK hD hDs hd hBf hB
    (fun T x hx ↦ (ZFSet.pair_mem_prod.mp (hBs hx)).1) fun a' F' he ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hfr
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds (hfu.subset (hDs hqD))
  exact ⟨b, G, (mem_stages hK.elem.1).mpr ⟨⟨hDs hqD, hqK⟩, ⟨hBs, hBf⟩, hB, hq b G rfl⟩,
    (hfu.le_iff.mp hqp).2.2, hqD⟩

/-- A member of a promise at the height of the submodel which avoids finitely many functions and
which refines a member in the submodel. -/
private theorem exists_member (hK : Model V θ K) (hP : nodes V ∈ K)
    (hp : ZFSet.pair a F ∈ conds V) (hpK : ZFSet.pair a F ∈ K) (hZ : Z ∈ F) {E : ZFSet.{u}}
    (hE : Funs E) (hEf : Set.Finite {x | x ∈ E}) (hET : ∀ T x, ZFSet.pair T x ∈ E → T ∈ K) :
    ∃ s ∈ fins V, ZFSet.pair (Model.height V K) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s a ∧
      ∀ c ∈ s, ∃ e ∈ nodes V, e ∈ K ∧ NodeLe e c := by
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  have h1K := hK.aleph1 hP
  have hfK := model_finSubsets_mem hK hP
  obtain ⟨-, ⟨-, hFp, hFc⟩, -, -, hsp⟩ := pair_mem_conds.mp hp
  have hZK := hK.countable_subset hFK hFc hZ
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ c ∈ ρ 1, LevLe c (ρ 0)) ∧
      ∀ Z ∈ ρ 2, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧
        Free s (ρ 1)) :=
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)).and (pureDelta0_spread 3 1 2 0)
  obtain ⟨α, hαK, hα, hl, hs⟩ := hK.witness h1K hR [a, F, fins V] (by simp [haK, hFK, hfK])
    (fun _ _ ↦ Iff.rfl) hsp
  have hαδ := mem_height hαK hα
  have ho := isOrdinal_aleph1In.mem hK.height_mem
  have hcK := model_cut_mem hK hE hEf hET hαK
  have hR' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 ∧
      (∀ c ∈ ρ 0, c ∉ ρ 3) ∧ Free (ρ 0) (ρ 4)) :=
    (PureDelta0.pair_mem 1 0 2).and ((PureDelta0.ball 0 (PureDelta0.mem 0 4).not).and
      (pureDelta0_free 0 4))
  obtain ⟨s₀, hs₀K, hs₀, hs₀Z, hs₀E, hs₀a⟩ := hK.witness hfK hR' [α, Z, cut V E α, a]
    (by simp [hαK, hZK, hcK, haK]) (fun _ _ ↦ Iff.rfl) (hs Z hZ _ (cut_mem_fins hE hEf))
  obtain ⟨hl₀, hex⟩ := (mem_proms.mp (hFp hZ)).2.2 α hα s₀ hs₀ hs₀Z
  obtain ⟨s, hsf, hsZ, hss⟩ := hex _ hK.height_mem (ho.isTransitive _ hαδ)
  have hn := (mem_fins.mp hs₀).1
  refine ⟨s, hsf, hsZ, fun c hc hcE ↦ ?_, hs₀a.above hl hl₀ (mem_fins.mp hsf).1 hss,
    fun c hc ↦ ?_⟩
  · obtain ⟨e, he, hec⟩ := hss c hc
    exact hs₀E e he (mem_cut.mpr ⟨hn he, hl₀ e he, c, hcE, hec⟩)
  · obtain ⟨e, he, hec⟩ := hss c hc
    exact ⟨e, hn he, fins_subset hK hs₀K hs₀ he, hec⟩

/-- Adding branches whose images form a new member of the image of a promise. -/
theorem Fusable.exists_lift_step (hfu : Fusable P) (H : IsoPair V θ K₁ K₂ h) (hP : nodes V ∈ K₁)
    (hh : apply h (nodes V) = nodes V)
    (hs : ZFSet.pair (ZFSet.pair a F) B ∈ stages P K₁ (Model.height V K₁)) (hZ : Z ∈ F) :
    ∃ C, ZFSet.pair (ZFSet.pair a F) C ∈ stages P K₁ (Model.height V K₁) ∧ B ⊆ C ∧
      NewLift (Model.height V K₁) h Z B C := by
  have hK := H.model₁
  have hK' := H.model₂
  have hKV := H.left.1
  have hP' : nodes V ∈ K₂ := hh ▸ H.image hP
  obtain ⟨⟨hpP, hpK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages hKV).mp hs
  have hp := hfu.subset hpP
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  obtain ⟨⟨-, han, hac⟩, ⟨-, -, hFc⟩, -⟩ := pair_mem_conds.mp hp
  obtain ⟨-, hp', hpK'⟩ := map_cond H hP hh hp hpK
  have hZK := hK.countable_subset hFK hFc hZ
  have hδ := H.height_eq
  let E := ZFSet.sep (fun c ↦ ∃ d ∈ B, Lift h d c) (ZFSet.prod K₂ (binPairs V))
  have hEm {c} (hc : c ∈ E) : ∃ T x, ZFSet.pair T x ∈ B ∧ T ∈ K₁ ∧
      c = ZFSet.pair (apply h T) x := by
    obtain ⟨-, d, hd, hdc⟩ := ZFSet.mem_sep.mp hc
    obtain ⟨T, x, rfl, hT, rfl⟩ := (lift_iff H).mp hdc
    exact ⟨T, x, hd, hT, rfl⟩
  have hEF : Funs E := fun c hc ↦ by
    obtain ⟨T, x, hd, -, rfl⟩ := hEm hc
    obtain ⟨_, _, he, -, hf, -⟩ := hB _ hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨_, _, rfl, hf⟩
  have hEf : Set.Finite {x | x ∈ E} := by
    refine (Set.Finite.biUnion hBf (t := fun d ↦ {c | Lift h d c}) fun d _ ↦
      Set.Subsingleton.finite fun c hc c' hc' ↦ ?_).subset fun c hc ↦ ?_
    · obtain ⟨T, x, rfl, -, rfl⟩ := (lift_iff H).mp hc
      obtain ⟨_, _, he, -, rfl⟩ := (lift_iff H).mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · obtain ⟨-, d, hd, hdc⟩ := ZFSet.mem_sep.mp hc
      exact Set.mem_biUnion (show d ∈ {x | x ∈ B} from hd) hdc
  obtain ⟨s, hsf, hsZ, hsE, hsa, hsK⟩ := exists_member hK' hP' hp' hpK'
    ((H.mem_iff hZK hFK).mp hZ) hEF hEf fun T x hx ↦ by
      obtain ⟨T, y, -, hT, he⟩ := hEm hx
      exact (ZFSet.pair_inj.mp he).1 ▸ H.image hT
  rw [← hδ] at hsZ
  obtain ⟨hsn, hsfin⟩ := mem_fins.mp hsf
  have hsl (c) (hc : c ∈ s) : Lev c (Model.height V K₁) :=
    isPromise_level ((pair_mem_conds.mp hp').2.1.2.1 ((H.mem_iff hZK hFK).mp hZ)) hsZ hc
  -- every element of `s` is the image of a branch
  have hpre (c) (hc : c ∈ s) : ∃ T ∈ trees V, ∃ x ∈ apply h T, T ∈ K₁ ∧
      apply h T ∈ trees V ∧ c = ZFSet.pair (apply h T) x := by
    obtain ⟨e, he, heK, hec⟩ := hsK c hc
    obtain ⟨S, y, rfl, _, x, rfl, rfl, -⟩ := hec
    obtain ⟨T, hT, hTK, rfl⟩ := exists_node_preimage H hP hh he heK
    have hn := pair_mem_nodes.mp (hsn hc)
    exact ⟨T, (pair_mem_nodes.mp hT).1, x, hn.2, (hK.unpair hTK).1, hn.1, rfl⟩
  have hbin (T x) (hT : T ∈ trees V) (hx : x ∈ T) : x ∈ binPairs V :=
    (pair_mem_pairSep.mp (pair_mem_nodes.mpr ⟨hT, hx⟩)).2.1
  let N := ZFSet.sep (fun d ↦ ∃ c ∈ s, Lift h d c) (ZFSet.prod K₁ (binPairs V))
  have hNm {d} (hd : d ∈ N) : ∃ T ∈ trees V, ∃ x ∈ apply h T, T ∈ K₁ ∧ apply h T ∈ trees V ∧
      d = ZFSet.pair T x ∧ ZFSet.pair (apply h T) x ∈ s := by
    obtain ⟨-, c, hc, hdc⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨T, x, rfl, hT, rfl⟩ := (lift_iff H).mp hdc
    obtain ⟨S, hS, y, hy, hSK, hS', he⟩ := hpre _ hc
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := H.inj hT hSK he'
    exact ⟨T, hS, x, hy, hT, hS', rfl, hc⟩
  have hNf : Set.Finite {x | x ∈ N} := by
    refine (Set.Finite.biUnion hsfin (t := fun c ↦ {d | Lift h d c}) fun c _ ↦
      Set.Subsingleton.finite fun d hd d' hd' ↦ ?_).subset fun d hd ↦ ?_
    · obtain ⟨T, x, rfl, hT, rfl⟩ := (lift_iff H).mp hd
      obtain ⟨S, y, rfl, hS, he⟩ := (lift_iff H).mp hd'
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [H.inj hT hS he']
    · obtain ⟨-, c, hc, hdc⟩ := ZFSet.mem_sep.mp hd
      exact Set.mem_biUnion (show c ∈ {x | x ∈ s} from hc) hdc
  refine ⟨B ∪ N, (mem_stages hKV).mpr ⟨⟨hpP, hpK⟩, ⟨fun d hd ↦ ?_, ?_⟩, fun d hd ↦ ?_,
    fun d hd e he hed ↦ ?_⟩, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    (newLift_iff H).mpr ⟨hZK, s, hsZ, fun c hc ↦ ⟨?_, fun d hd hdc ↦ ?_⟩⟩⟩
  · rcases ZFSet.mem_union.mp hd with hd | hd
    exacts [hBs hd, ZFSet.sep_subset hd]
  · exact (hBf.union hNf).subset fun d hd ↦ ZFSet.mem_union.mp hd
  · rcases ZFSet.mem_union.mp hd with hd | hd
    · exact hB d hd
    obtain ⟨T, hT, x, hx, hTK, hT', rfl, hc⟩ := hNm hd
    obtain ⟨_, _, he, -, hf, hdx, hr⟩ := isBranch_of_node hK.height_mem (hsn hc) (hsl _ hc)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨T, x, rfl, hT, hf, hdx, fun γ hγ ↦ ?_⟩
    obtain ⟨y, hy, hyd, hyx⟩ := hr γ hγ
    have hγ' : γ ∈ K₂ := (ZFSet.mem_inter.mp (hδ ▸ hγ)).1
    have hyK := level_subset hK' hT' (H.image hTK) hy (hyd.symm ▸ hγ')
    obtain ⟨S, hS, hSK, he⟩ := exists_node_preimage H hP hh (pair_mem_nodes.mpr ⟨hT', hy⟩)
      (hK'.pair (H.image hTK) hyK)
    obtain rfl := H.inj (hK.unpair hSK).1 hTK he
    exact ⟨y, (pair_mem_nodes.mp hS).2, hyd, hyx⟩
  · rcases ZFSet.mem_union.mp hd with hd | hd
    · exact hfr d hd e he hed
    obtain ⟨T, hT, x, hx, hTK, hT', rfl, hc⟩ := hNm hd
    have heK := hK.countable_subset haK hac he
    obtain ⟨S, y, rfl, _, _, h', rfl, hyx⟩ := hed
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    have hm := (H.mem_iff heK haK).mp he
    rw [(map_node H hP hh (han he) heK).2] at hm
    exact hsa _ hc _ hm (nodeLe_pair.mpr ⟨rfl, hyx⟩)
  · obtain ⟨T, hT, x, hx, hTK, hT', rfl⟩ := hpre c hc
    have hl := (lift_iff H).mpr ⟨T, x, rfl, hTK, rfl⟩
    exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hTK, hbin _ x hT' hx⟩, _, hc, hl⟩)), hl⟩
  · obtain ⟨T, hT, x, hx, hTK, hT', rfl⟩ := hpre c hc
    exact hsE _ hc (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨H.image hTK, hbin _ x hT' hx⟩,
      d, hd, hdc⟩)

/-- A run of a total relation indexed by a countable set, visiting every index infinitely often. -/
theorem exists_run (hA : A ∈ V) (ha : a ∈ A) (hW : W ∈ V) (hc : IsCountableIn V W) (hw : w ∈ W)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (ht : ∀ w ∈ W, ∀ x ∈ A, ∃ y ∈ A, R w x y) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega A f ∧ ∃ r v : ℕ → ZFSet.{u},
      (∀ x, x ∈ ran f ↔ ∃ n, x = r n) ∧ (∀ n, r n ∈ A) ∧ r 0 = a ∧
      (∀ n, R (v n) (r n) (r (n + 1))) ∧ ∀ w ∈ W, ∀ N, ∃ n > N, v n = w := by
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hI : ZFSet.prod W ZFSet.omega ∈ V := prod_mem hW hωV
  obtain ⟨e, he, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI hωV
    (ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.omega_zero⟩)
    (isCountableIn_prod hW hωV hc isCountableIn_omega)
  have hef := isFunction_of_isFunc hes.1
  let Q (k x y : ZFSet.{u}) := ∃ w ∈ W, ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ ZFSet.prod W ZFSet.omega,
    ∃ q ∈ e, (t = ZFSet.pair w m ∧ q = ZFSet.pair k t) ∧ R w x y
  have hQ : Definable3 V Q := by
    have htr := trans (M := V)
    refine (DefinablePred.bex_const htr hW (DefinablePred.bex_const htr hωV
      (DefinablePred.bex_const htr hI (DefinablePred.bex_const htr he
        (((PureDelta0.isPair 3 2 1).and (PureDelta0.isPair 4 1 0)).toDefinablePred.and
          (hR.reindex (fun | 0 => 3 | 1 => 5 | _ => 6))))))).of_iff fun _ _ ↦ ?_
    exact Iff.rfl
  obtain ⟨f, hf, hfA, hf0, hfs⟩ := exists_sequence_of_definable hA ha hQ fun k hk x hx ↦ by
    obtain ⟨w, hw, m, hm, he'⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hes.1 hk)
    obtain ⟨y, hy, hxy⟩ := ht w hw x hx
    exact ⟨y, hy, w, hw, m, hm, _, apply_mem_codomain hes.1 hk, _,
      pair_apply_mem hef ((dom_eq_of_isFunc hes.1).symm ▸ hk), ⟨he', rfl⟩, hxy⟩
  have hv (n : ℕ) : ∃ w, (∃ m, ZFSet.pair (zfNat n) (ZFSet.pair w m) ∈ e) ∧
      R w (apply f (zfNat n)) (apply f (zfNat (n + 1))) := by
    obtain ⟨w, -, m, -, t, -, q, hq, ⟨rfl, rfl⟩, h⟩ := hfs (zfNat n) (zfNat_mem_omega n)
    exact ⟨w, ⟨m, hq⟩, h⟩
  choose v hve hvR using hv
  have hff := isFunction_of_isFunc hfA
  refine ⟨f, hf, hfA, fun n ↦ apply f (zfNat n), v, fun x ↦ ?_,
    fun n ↦ apply_mem_codomain hfA (zfNat_mem_omega n), hf0, hvR, fun w hw N ↦ ?_⟩
  · rw [mem_ran]
    constructor
    · rintro ⟨k, hk⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfA.1 hk)).1
      exact ⟨n, (apply_eq_of_mem hff hk).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, pair_apply_mem hff ((dom_eq_of_isFunc hfA).symm ▸ zfNat_mem_omega n)⟩
  · have hk (m : ℕ) : ∃ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair w (zfNat m)) ∈ e := by
      obtain ⟨k, hk, hke⟩ := hes.2 _ (ZFSet.pair_mem_prod.mpr ⟨hw, zfNat_mem_omega m⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, hke⟩
    choose k hk using hk
    have hinj : Function.Injective k := fun m n hmn ↦ by
      have h₁ := hk m
      rw [hmn] at h₁
      have h₂ := (ZFSet.pair_inj.mp (hef.2 _ _ _ h₁ (hk n))).2
      by_contra hne
      exact zfNat_ne_of_ne hne h₂
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := Set.Infinite.exists_gt
      (Set.infinite_range_of_injective hinj) N
    obtain ⟨m', hm'⟩ := hve (k m)
    exact ⟨k m, hm, (ZFSet.pair_inj.mp (hef.2 _ _ _ hm' (hk m))).1⟩

end TopologyByExample.Forcing.TreePoset
