/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallPoset
public import TopologyByExample.Forcing.TreePoset.Main
import all TopologyByExample.Forcing.TreePoset.Main

/-!
# Meeting a dense set of small conditions while keeping branches free

Let `K` be a countable elementary submodel of height `δ`, let `p ∈ K` be a small condition and let
`B` be a finite set of branches of length `δ` which are free for `p`. Every dense set of small
conditions which belongs to `K` contains an extension of `p` in `K` for which `B` is free. The proof
is that for the poset of all conditions. The promise used there is replaced by a small one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T x c d e s t a b α β γ δ X Z θ K F G D B p q : ZFSet.{u}}

/-- If all restrictions of `X` belong to `Z`, they are refined at all heights. -/
private theorem cut_mem_hull' (hK : Model V θ K) (hP : nodes V ∈ K) (hZ : Z ∈ K)
    (hX : ∀ d ∈ X, IsBranch V (Model.height V K) d) (hf : Set.Finite {x | x ∈ X})
    (hT : ∀ T x, ZFSet.pair T x ∈ X → T ∈ K) (hβ : β ∈ Model.height V K)
    (h : ∀ γ ∈ Model.height V K, β ⊆ γ → ZFSet.pair γ (cut V X γ) ∈ Z) :
    ZFSet.pair β (cut V X β) ∈ hull V Z := by
  refine mem_hull.mpr ⟨h β hβ fun _ h ↦ h, ?_⟩
  have hβK := (ZFSet.mem_inter.mp hβ).1
  have hcK := model_cut_mem hK (funs_of_branch hX) hf hT hβK
  by_contra hn
  push Not at hn
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ⊆ ρ 0 ∧ ∀ s ∈ ρ 2, ZFSet.pair (ρ 0) s ∈ ρ 3 →
      ¬ Above s (ρ 4)) :=
    (PureDelta0.subset 1 0).and (.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (pureDelta0_above 0 5).not))
  obtain ⟨γ, hγK, hγ, hβγ, hγs⟩ := hK.witness (hK.aleph1 hβK) hR [β, fins V, Z, cut V X β]
    (by simp [hβK, hcK, hZ, model_finSubsets_mem hK hP]) (fun _ _ ↦ Iff.rfl) hn
  exact hγs _ (cut_mem_fins (funs_of_branch hX) hf) (h γ (mem_height hγK hγ) hβγ)
    (above_cut hX hβ hβγ)

/-- **The main lemma.** A dense set of the submodel is met below `p` by a condition of the
submodel for which finitely many given branches remain free. -/
theorem exists_free (hK : Model V θ K) (hP : nodes V ∈ K) (hp' : p ∈ conds' V)
    (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ conds' V) (hD : (smallPoset V).IsDense D)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a) :
    ∃ q ∈ D, q ∈ K ∧ (smallPoset V).Le q p ∧ ∀ b G, q = ZFSet.pair b G → Free B b := by
  have hp := (ZFSet.mem_inter.mp hp').1
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  have haK := (hK.unpair hpK).1
  have h1K := hK.aleph1 hP
  have hFK := model_finSubsets_mem hK hP
  have hFs := funs_of_branch hB
  have ha := hfree a F rfl
  obtain ⟨-, -, -, -, α₀, hα₀, hl₀, -⟩ := pair_mem_conds.mp hp
  obtain ⟨α, hαK, hα, hl⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ a, LevLe c α)
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [a] (by simpa using haK) (fun _ _ ↦ Iff.rfl)
    ⟨α₀, hα₀, hl₀⟩
  have hαδ := mem_height hαK hα
  have ho := isOrdinal_aleph1In.mem hK.height_mem
  let s := cut V B α
  have hsK : s ∈ K := model_cut_mem hK hFs hBf hBT hαK
  let Z := ZFSet.sep (fun z ↦ ∃ β t, z = ZFSet.pair β t ∧ Bad D (ZFSet.pair a F) α s β t)
    (ZFSet.prod (aleph1In V) (fins V))
  have hZK : Z ∈ K := hK.sep (model_prod_mem hK h1K hFK) pureDelta0_bad
    [D, ZFSet.pair a F, α, s] (by simp [hDK, hpK, hαK, hsK]) fun _ _ ↦ Iff.rfl
  have hZ {β t} : ZFSet.pair β t ∈ Z ↔ (β ∈ aleph1In V ∧ t ∈ fins V) ∧
      Bad D (ZFSet.pair a F) α s β t := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨β, t, rfl, h⟩⟩
    rintro ⟨_, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hsa : Free s a := fun c hc e he hec ↦ by
    obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
    exact ha d hd e he (hec.trans hcd)
  by_contra hno
  push Not at hno
  -- every restriction of `B` is bad
  have hBZ (γ) (hγ : γ ∈ Model.height V K) (hαγ : α ⊆ γ) : ZFSet.pair γ (cut V B γ) ∈ Z := by
    obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
    refine hZ.mpr ⟨⟨hγ1, cut_mem_fins hFs hBf⟩, hαγ, fun c hc ↦ (mem_cut.mp hc).2.1,
      above_cut hB hαδ hαγ, fun hex ↦ ?_⟩
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CondLe (ρ 0) (ρ 1) ∧ ∃ b G,
        ρ 0 = ZFSet.pair b G ∧ (∀ e ∈ b, LevLe e (ρ 2)) ∧ Free (ρ 3) b) :=
      (pureDelta0_condLe 0 1).and (.bex_pair 0 ((PureDelta0.ball 1
        (pureDelta0_levLe 0 5)).and (pureDelta0_free 5 1)))
    obtain ⟨q, hqK, hqD, hqp, b, G, rfl, hbl, hbf⟩ := hK.witness hDK hR
      [ZFSet.pair a F, γ, cut V B γ]
      (by simp [hpK, hγK, model_cut_mem hK hFs hBf hBT hγK]) (fun _ _ ↦ Iff.rfl) hex
    obtain ⟨b', G', he, hnf⟩ := hno _ hqD hqK (small_le_iff.mpr ⟨hDs hqD, hp', hqp⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine hnf fun d hd e he hed ↦ ?_
    obtain ⟨c, hc, hcd⟩ := (hB d hd).exists_cut hd hγ
    exact hbf c hc e he (nodeLe_of_level hFs hd hed hcd (hbl e he) (mem_cut.mp hc).2.1)
  have hhull : hull V Z ∈ proms V := by
    refine hull_mem_proms (hK.trans hZK) ZFSet.sep_subset (fun β t h ↦ (hZ.mp h).2.2.1) ?_
    intro β t γ r ht hr hrt η hη hβη hηγ
    obtain ⟨-, hαβ, -, hts, -⟩ := hZ.mp ht
    obtain ⟨⟨hγ, hrf⟩, hαγ, hrl, hrs, hrn⟩ := hZ.mp hr
    obtain ⟨hrn', hrfin⟩ := mem_fins.mp hrf
    have hrF := funs_of_nodes hrn'
    have hαη : α ⊆ η := fun _ h ↦ hβη (hαβ h)
    refine hZ.mpr ⟨⟨hη, cut_mem_fins hrF hrfin⟩, hαη, fun c hc ↦ (mem_cut.mp hc).2.1,
      fun c hc ↦ ?_, ?_⟩
    · obtain ⟨-, hcl, d, hd, hcd⟩ := mem_cut.mp hc
      obtain ⟨b, hb, hbd⟩ := hrs d hd
      exact ⟨b, hb, nodeLe_of_level hrF hd hbd hcd ((mem_cut.mp hb).2.1.le.mono hαη) hcl⟩
    · rintro ⟨q, hqD, hqp, b, G, rfl, hbl, hbf⟩
      refine hrn ⟨_, hqD, hqp, b, G, rfl, fun e he ↦ (hbl e he).mono hηγ, fun d hd e he hed ↦ ?_⟩
      obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp (hrn' hd)
      have hdx := lev_pair.mp (hrl _ hd)
      obtain ⟨y, hy, hyd, hyx⟩ := exists_restrict (mem_trees.mp hT).2 hx hη (hdx.symm ▸ hηγ)
      have hle : NodeLe (ZFSet.pair T y) (ZFSet.pair T x) := nodeLe_pair.mpr ⟨rfl, hyx⟩
      have hyl : Lev (ZFSet.pair T y) η := lev_pair.mpr hyd
      exact hbf _ (mem_cut.mpr ⟨pair_mem_nodes.mpr ⟨hT, hy⟩, hyl, _, hd, hle⟩) e he
        (nodeLe_of_level hrF hd hed hle (hbl e he) hyl)
  have hne := cut_mem_hull' hK hP hZK hB hBf hBT hαδ hBZ
  have hp'' := insert_promise hp hhull ⟨_, hne⟩ hα fun β hβ hαβ r hr hrZ ↦
    hsa.above hl (fun c hc ↦ (mem_cut.mp hc).2.1) (mem_fins.mp hr).1
      (hZ.mp (mem_hull.mp hrZ).1).2.2.2.1
  obtain ⟨F', hF', hsm, hthin⟩ := exists_thin hp''
  obtain ⟨Y, hY, hYh⟩ := hthin _ (ZFSet.mem_insert _ _)
  have hFs' : F ⊆ F' := fun Z hZ ↦
    hsm Z (ZFSet.mem_insert_of_mem _ hZ) ((pair_mem_conds'.mp hp').2 Z hZ)
  obtain ⟨q, hqD, hqp⟩ := hD _ hF'
  obtain ⟨hq, -, hqp⟩ := small_le_iff.mp hqp
  replace hq := (ZFSet.mem_inter.mp hq).1
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hq
  obtain ⟨-, -, -, -, β, hβ, hbl, hbs⟩ := pair_mem_conds.mp hq
  obtain ⟨hab, hFG⟩ := condLe_pair.mp hqp
  obtain ⟨r, -, hrZ, -, hrf⟩ := hbs _ (hFG hY) ∅ empty_mem_fins
  exact (hZ.mp (mem_hull.mp (hYh hrZ)).1).2.2.2.2 ⟨_, hqD, condLe_pair.mpr ⟨hab, fun _ h ↦
    hFG (hFs' h)⟩, b, G, rfl, hbl, hrf⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
