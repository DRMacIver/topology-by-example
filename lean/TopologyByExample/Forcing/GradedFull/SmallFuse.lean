/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallFree
public import TopologyByExample.Forcing.GradedFull.SmallMove
public import TopologyByExample.Forcing.TreePoset.Fusion
import all TopologyByExample.Forcing.TreePoset.Fusion

/-!
# The fusion for small conditions

This is the fusion for the poset of all conditions, for small conditions and for isomorphisms which
fix the set of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit ProperIteration TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h j T S x y c d s a b α β γ δ F G p q z w v A B C D W Z : ZFSet.{u}}

variable (V) in
/-- The stages of the fusion. -/
def stages' (K δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p B ↦ (∀ d ∈ B, IsBranch V δ d) ∧
    ∃ a F, p = ZFSet.pair a F ∧ Free B a) (conds' V ∩ K)
      (b3FinSubsetsIn V (ZFSet.prod K (binPairs V)))

/-- The defining property of the stages of the construction. -/
theorem mem_stages' (hK : K ∈ V) : ZFSet.pair (ZFSet.pair a F) B ∈ stages' V K δ ↔
    (ZFSet.pair a F ∈ conds' V ∧ ZFSet.pair a F ∈ K) ∧
      (B ⊆ ZFSet.prod K (binPairs V) ∧ Set.Finite {x | x ∈ B}) ∧
      (∀ d ∈ B, IsBranch V δ d) ∧ Free B a := by
  rw [stages', pair_mem_sep, ZFSet.mem_inter, mem_finSubsetsIn_iff (prod_mem hK binPairs_mem)]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    ⟨?_, fun h ↦ ⟨a, F, rfl, h⟩⟩
  rintro ⟨_, _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- A stage consists of a condition and a set of branches. -/
theorem exists_of_mem_stages' (hx : x ∈ stages' V K δ) :
    ∃ a F B, x = ZFSet.pair (ZFSet.pair a F) B := by
  obtain ⟨_, -, B, -, rfl, -, a, F, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
  exact ⟨a, F, B, rfl⟩

/-- The set of stages is in the model. -/
theorem stages'_mem (hK : K ∈ V) (hδ : δ ∈ V) : stages' V K δ ∈ V := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ d ∈ ρ 1, ∃ T x, d = ZFSet.pair T x ∧ T ∈ ρ 2 ∧
      IsFunction x ∧ dom x = ρ 3 ∧ ∀ γ ∈ ρ 3, ∃ y ∈ T, dom y = γ ∧ y ⊆ x) ∧
      ∃ a F, ρ 0 = ZFSet.pair a F ∧ Free (ρ 1) a) :=
    (PureDelta0.ball 1 (pureDelta0_isBranch 3 4 0)).and (.bex_pair 0 (pureDelta0_free 3 1))
  refine pairSep_mem ((hR.toDefinable2 (M := V) [trees V, δ] (by
    simp [trees_mem, hδ])).of_iff fun _ _ ↦ Iff.rfl) (inter_mem conds'_mem hK)
      (b3FinSubsetsIn_mem (prod_mem hK binPairs_mem))

/-- Extending the condition of a stage into a dense set. -/
theorem exists_dense_step (hK : Model V θ K) (hP : nodes V ∈ K)
    (hs : ZFSet.pair (ZFSet.pair a F) B ∈ stages' V K (Model.height V K)) (hD : D ∈ K)
    (hDs : D ⊆ conds' V) (hd : (smallPoset V).IsDense D) :
    ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages' V K (Model.height V K) ∧
      CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ ZFSet.pair b G ∈ D := by
  obtain ⟨⟨hp, hpK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages' hK.elem.1).mp hs
  obtain ⟨q, hqD, hqK, hqp, hq⟩ := exists_free hK hP hp hpK hD hDs hd hBf hB
    (fun T x hx ↦ (ZFSet.pair_mem_prod.mp (hBs hx)).1) fun a' F' he ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hfr
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds (ZFSet.mem_inter.mp (hDs hqD)).1
  exact ⟨b, G, (mem_stages' hK.elem.1).mpr ⟨⟨hDs hqD, hqK⟩, ⟨hBs, hBf⟩, hB, hq b G rfl⟩,
    (small_le_iff.mp hqp).2.2, hqD⟩

/-- A member of a promise at the height of the submodel which avoids finitely many functions and
which refines a member in the submodel. -/
private theorem exists_member (hK : Model V θ K) (hP : nodes V ∈ K)
    (hp : ZFSet.pair a F ∈ conds' V) (hpK : ZFSet.pair a F ∈ K) (hZ : Z ∈ F) {E : ZFSet.{u}}
    (hE : Funs E) (hEf : Set.Finite {x | x ∈ E}) (hET : ∀ T x, ZFSet.pair T x ∈ E → T ∈ K) :
    ∃ s ∈ fins V, ZFSet.pair (Model.height V K) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s a ∧
      ∀ c ∈ s, ∃ e ∈ nodes V, e ∈ K ∧ NodeLe e c := by
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  have h1K := hK.aleph1 hP
  have hfK := model_finSubsets_mem hK hP
  obtain ⟨-, ⟨-, hFp, hFc⟩, -, -, hsp⟩ := pair_mem_conds.mp (ZFSet.mem_inter.mp hp).1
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
theorem exists_lift_step (H : IsoPair V θ K₁ K₂ h) (hP : nodes V ∈ K₁)
    (hh : apply h (nodes V) = nodes V)
    (hs : ZFSet.pair (ZFSet.pair a F) B ∈ stages' V K₁ (Model.height V K₁)) (hZ : Z ∈ F) :
    ∃ C, ZFSet.pair (ZFSet.pair a F) C ∈ stages' V K₁ (Model.height V K₁) ∧ B ⊆ C ∧
      NewLift (Model.height V K₁) h Z B C := by
  have hK := H.model₁
  have hK' := H.model₂
  have hKV := H.left.1
  have hP' : nodes V ∈ K₂ := hh ▸ H.image hP
  obtain ⟨⟨hp, hpK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages' hKV).mp hs
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  obtain ⟨⟨-, han, hac⟩, ⟨-, -, hFc⟩, -⟩ := pair_mem_conds.mp (ZFSet.mem_inter.mp hp).1
  obtain ⟨-, hp', hpK'⟩ := move_cond H hP hh hp hpK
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
    isPromise_level ((pair_mem_conds.mp (ZFSet.mem_inter.mp hp').1).2.1.2.1
      ((H.mem_iff hZK hFK).mp hZ)) hsZ hc
  -- every element of `s` is the image of a branch
  have hpre (c) (hc : c ∈ s) : ∃ T ∈ trees V, ∃ x ∈ apply h T, T ∈ K₁ ∧
      apply h T ∈ trees V ∧ c = ZFSet.pair (apply h T) x := by
    obtain ⟨e, he, heK, hec⟩ := hsK c hc
    obtain ⟨S, y, rfl, _, x, rfl, rfl, -⟩ := hec
    obtain ⟨T, hT, hTK, rfl⟩ := exists_preimage H hP hh he heK
    have hn := pair_mem_nodes.mp (hsn hc)
    exact ⟨T, (pair_mem_nodes.mp hT).1, x, hn.2, (hK.unpair hTK).1, hn.1, rfl⟩
  have hbin (T x) (hT : T ∈ trees V) (hx : x ∈ T) : x ∈ binPairs V :=
    (pair_mem_sep.mp (pair_mem_nodes.mpr ⟨hT, hx⟩)).2.1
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
  refine ⟨B ∪ N, (mem_stages' hKV).mpr ⟨⟨hp, hpK⟩, ⟨fun d hd ↦ ?_, ?_⟩, fun d hd ↦ ?_,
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
    obtain ⟨S, hS, hSK, he⟩ := exists_preimage H hP hh (pair_mem_nodes.mpr ⟨hT', hy⟩)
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
    rw [(move_node H hP hh (han he) heK).2] at hm
    exact hsa _ hc _ hm (nodeLe_pair.mpr ⟨rfl, hyx⟩)
  · obtain ⟨T, hT, x, hx, hTK, hT', rfl⟩ := hpre c hc
    have hl := (lift_iff H).mpr ⟨T, x, rfl, hTK, rfl⟩
    exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hTK, hbin _ x hT' hx⟩, _, hc, hl⟩)), hl⟩
  · obtain ⟨T, hT, x, hx, hTK, hT', rfl⟩ := hpre c hc
    exact hsE _ hc (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨H.image hTK, hbin _ x hT' hx⟩,
      d, hd, hdc⟩)


end TopologyByExample.Forcing.PartitionForcing.SmallTrees
