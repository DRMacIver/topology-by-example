/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Meeting a dense set while keeping finitely many branches free

Let `K` be a countable elementary submodel of height `δ`, let `p ∈ K` be a condition and let `B`
be a finite set of cofinal branches of trees `T` restricted to `δ`, with `T ∈ K`, none of which
passes through a node of the antichain of `p`. The branches need not have an upper bound in `T`.
Then every dense set in `K` contains a condition of `K` below `p` with the same property.

This is proved for each poset of conditions which is closed under the operations of the fusion,
for instance the poset of all conditions.

Otherwise the finite sets of nodes which are not free for any small enough condition of the dense
set include all restrictions of `B`, so the hereditarily extendible ones among them form a
nonempty promise. Adding this promise to `p` gives a contradiction.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T x c d e s t a b α β γ δ X Z θ K F G D B p q : ZFSet.{u}} {P : ForcingPoset V}

/-- The poset `P` consists of conditions with the usual order and is closed under the operations
used in the fusion. -/
structure Fusable (P : ForcingPoset V) : Prop where
  /-- The elements of `P` are conditions. -/
  subset : P.P ⊆ conds V
  /-- The order of `P` is the order of conditions. -/
  le_iff : ∀ {p q : ZFSet.{u}}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ CondLe p q
  /-- If a promise can be added to an element of `P`, then a part of it can be added in `P`. -/
  insert : ∀ {a F Z : ZFSet.{u}}, ZFSet.pair a F ∈ P.P → ZFSet.pair a (insert Z F) ∈ conds V →
    ∃ G, ZFSet.pair a G ∈ P.P ∧ F ⊆ G ∧ ∃ Y ∈ G, Y ⊆ Z
  /-- Isomorphisms of submodels which fix the set of nodes map elements of `P` to elements. -/
  map : ∀ {θ K₁ K₂ h a F : ZFSet.{u}}, IsoPair V θ K₁ K₂ h → nodes V ∈ K₁ →
    apply h (nodes V) = nodes V → ZFSet.pair a F ∈ P.P → ZFSet.pair a F ∈ K₁ →
      ZFSet.pair (apply h a) (apply h F) ∈ P.P
  /-- A condition is in `P` if each of its promises occurs in an element of `P`. -/
  closed : ∀ {a F : ZFSet.{u}}, ZFSet.pair a F ∈ conds V →
    (∀ Z ∈ F, ∃ b G, ZFSet.pair b G ∈ P.P ∧ Z ∈ G) → ZFSet.pair a F ∈ P.P

/-- The poset of all conditions is closed under the operations of the fusion. -/
theorem fusable_treePoset : Fusable (treePoset V) where
  subset := fun _ h ↦ h
  le_iff := le_iff
  insert := fun _ h ↦ ⟨_, h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, _, ZFSet.mem_insert _ _,
    fun _ h ↦ h⟩
  map := fun H hP hh hp hpK ↦ (map_cond H hP hh hp hpK).2.1
  closed := fun h _ ↦ h

/-- Cuts of a set of branches at higher levels are above the cuts at lower levels. -/
theorem above_cut (hX : ∀ d ∈ X, IsBranch V δ d) (hβ : β ∈ δ) (h : β ⊆ γ) :
    Above (cut V X γ) (cut V X β) := fun c hc ↦ by
  obtain ⟨-, hl, d, hd, hcd⟩ := mem_cut.mp hc
  obtain ⟨b, hb, hbd⟩ := (hX d hd).exists_cut hd hβ
  exact ⟨b, hb, nodeLe_of_level (funs_of_branch hX) hd hbd hcd
    ((mem_cut.mp hb).2.1.le.mono h) hl⟩

/-- The restriction of a finite set of branches of trees of the submodel to a height in the
submodel belongs to the submodel. -/
theorem model_cut_mem (h : Model V θ K) (hX : Funs X) (hf : Set.Finite {x | x ∈ X})
    (hT : ∀ T x, ZFSet.pair T x ∈ X → T ∈ K) (hβ : β ∈ K) : cut V X β ∈ K := by
  refine h.finite_mem hβ (finite_cut hX hf) fun c hc ↦ ?_
  obtain ⟨hn, hl, d, hd, T, x, rfl, _, y, rfl, rfl, -⟩ := mem_cut.mp hc
  exact node_mem_of_level h hn (hT T y hd) ((lev_pair.mp hl).symm ▸ hβ)

variable (V) in
/-- The members of `Z` which are refined at all higher heights by members of `Z`. -/
def hull (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ β t, z = ZFSet.pair β t ∧ ∀ γ ∈ aleph1In V, β ⊆ γ →
    ∃ s ∈ fins V, ZFSet.pair γ s ∈ Z ∧ Above s t) Z

/-- The defining property of the hull. -/
theorem mem_hull : ZFSet.pair β t ∈ hull V Z ↔ ZFSet.pair β t ∈ Z ∧
    ∀ γ ∈ aleph1In V, β ⊆ γ → ∃ s ∈ fins V, ZFSet.pair γ s ∈ Z ∧ Above s t := by
  rw [hull, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨β, t, rfl, h⟩⟩
  rintro ⟨_, _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

section

variable {W : Set ZFSet.{u}} [TransitiveModel W]

/-- Reflection of the height of a missing refinement, with the original domain of tuples. -/
theorem cut_mem_hull_of_mem (hK : Model W θ K) (h₁ : aleph1In W = aleph1In V)
    (hF : fins V ∈ K) (hZ : Z ∈ K)
    (hX : ∀ d ∈ X, IsBranch V (Model.height W K) d) (hf : Set.Finite {x | x ∈ X})
    (hβ : β ∈ Model.height W K) (hcK : cut V X β ∈ K)
    (h : ∀ γ ∈ Model.height W K, β ⊆ γ → ZFSet.pair γ (cut V X γ) ∈ Z) :
    ZFSet.pair β (cut V X β) ∈ hull V Z := by
  refine mem_hull.mpr ⟨h β hβ fun _ h ↦ h, ?_⟩
  have hβK := (ZFSet.mem_inter.mp hβ).1
  by_contra hn
  push Not at hn
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ⊆ ρ 0 ∧ ∀ s ∈ ρ 2, ZFSet.pair (ρ 0) s ∈ ρ 3 →
      ¬ Above s (ρ 4)) :=
    (PureDelta0.subset 1 0).and (.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (pureDelta0_above 0 5).not))
  have hω : aleph1In V ∈ K := h₁ ▸ hK.aleph1 hβK
  obtain ⟨γ, hγK, hγ, hβγ, hγs⟩ := hK.witness hω hR [β, fins V, Z, cut V X β]
    (by simp [hβK, hcK, hZ, hF]) (fun _ _ ↦ Iff.rfl) hn
  exact hγs _ (cut_mem_fins (funs_of_branch hX) hf) (h γ (mem_height hγK (h₁.symm ▸ hγ)) hβγ)
    (above_cut hX hβ hβγ)

/-- The pruned part of a family of old tuples is a promise on the old trees.
The family itself can be new. -/
theorem hull_isPromise (hsub : V ⊆ W) (h₁ : aleph1In W = aleph1In V) (hZ : Z ∈ W)
    (hl : ∀ β t, ZFSet.pair β t ∈ Z → ∀ c ∈ t, Lev c β)
    (hc : ∀ β t γ s, ZFSet.pair β t ∈ Z → ZFSet.pair γ s ∈ Z → Above s t → ∀ η ∈ aleph1In V,
      β ⊆ η → η ⊆ γ → ZFSet.pair η (cut V s η) ∈ Z) :
    IsPromise V (hull V Z) := by
  intro β hβ t ht hz
  obtain ⟨htZ, hex⟩ := mem_hull.mp hz
  refine ⟨hl β t htZ, fun γ hγ hβγ ↦ ?_⟩
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [γ, t] (by
    simp [trans aleph1In_mem hγ, trans fins_mem ht])
  have hγK := hk γ (by simp)
  have htK := hk t (by simp)
  obtain ⟨θ', K', hK', hk'⟩ := exists_model_list (V := W) [K, Z, fins V] (by
    simp [hsub hK.elem.1, hZ, hsub fins_mem])
  have hKK' := hK'.countable_subset (hk' K (by simp)) (HasInjectionIn.mono hK.elem.2.1 hsub)
  have hδ : Model.height W K' ∈ aleph1In V := h₁ ▸ hK'.height_mem
  have ho := isOrdinal_aleph1In.mem hδ
  have hγδ : γ ∈ Model.height W K' := mem_height (hKK' hγK) (h₁.symm ▸ hγ)
  obtain ⟨s, hs, hsZ, hst⟩ := hex _ hδ fun _ h ↦ ho.isTransitive _ hγδ (hβγ h)
  have hsn := (mem_fins.mp hs).1
  have hsB (d) (hd : d ∈ s) : IsBranch V (Model.height W K') d :=
    isBranch_of_node hδ (hsn hd) (hl _ _ hsZ d hd)
  have hsT (T x) (hd : ZFSet.pair T x ∈ s) : T ∈ K := by
    obtain ⟨c, hc, S, y, rfl, _, _, h, rfl, -⟩ := hst _ hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact (hK.unpair (fins_subset hK htK ht hc)).1
  have hcut := model_cut_mem hK (funs_of_branch hsB) (mem_fins.mp hs).2 hsT hγK
  refine ⟨_, cut_mem_fins (funs_of_nodes hsn) (mem_fins.mp hs).2,
    cut_mem_hull_of_mem hK' h₁ (hk' _ (by simp)) (hk' _ (by simp))
      hsB (mem_fins.mp hs).2 hγδ (hKK' hcut) (fun η hη hγη ↦
        hc β t _ s htZ hsZ hst η (h₁ ▸ (ZFSet.mem_inter.mp hη).2)
          (fun _ h ↦ hγη (hβγ h)) (ho.isTransitive _ hη)), fun c hcs ↦ ?_⟩
  obtain ⟨-, hcl, d, hd, hcd⟩ := mem_cut.mp hcs
  obtain ⟨b, hb, hbd⟩ := hst d hd
  exact ⟨b, hb, nodeLe_of_level (funs_of_nodes hsn) hd hbd hcd
    ((hl β t htZ b hb).le.mono hβγ) hcl⟩

end

/-- If all restrictions of `X` belong to `Z`, they are refined at all heights. -/
theorem cut_mem_hull (hK : Model V θ K) (hP : nodes V ∈ K) (hZ : Z ∈ K)
    (hX : ∀ d ∈ X, IsBranch V (Model.height V K) d) (hf : Set.Finite {x | x ∈ X})
    (hT : ∀ T x, ZFSet.pair T x ∈ X → T ∈ K) (hβ : β ∈ Model.height V K)
    (h : ∀ γ ∈ Model.height V K, β ⊆ γ → ZFSet.pair γ (cut V X γ) ∈ Z) :
    ZFSet.pair β (cut V X β) ∈ hull V Z := by
  have hβK := (ZFSet.mem_inter.mp hβ).1
  exact cut_mem_hull_of_mem hK rfl (model_finSubsets_mem hK hP) hZ hX hf hβ
    (model_cut_mem hK (funs_of_branch hX) hf hT hβK) h

/-- The extendible part of a family closed under restriction is a promise. -/
theorem hull_mem_proms (hZV : Z ∈ V) (hZs : Z ⊆ ZFSet.prod (aleph1In V) (fins V))
    (hl : ∀ β t, ZFSet.pair β t ∈ Z → ∀ c ∈ t, Lev c β)
    (hc : ∀ β t γ s, ZFSet.pair β t ∈ Z → ZFSet.pair γ s ∈ Z → Above s t → ∀ η ∈ aleph1In V,
      β ⊆ η → η ⊆ γ → ZFSet.pair η (cut V s η) ∈ Z) : hull V Z ∈ proms V := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ β t, ρ 0 = ZFSet.pair β t ∧ ∀ γ ∈ ρ 1, β ⊆ γ →
      ∃ s ∈ ρ 2, ZFSet.pair γ s ∈ ρ 3 ∧ Above s t) :=
    .bex_pair 0 (.ball 3 ((PureDelta0.subset 2 0).imp (.bex 5
      ((PureDelta0.pair_mem 1 0 7).and (pureDelta0_above 0 2)))))
  exact mem_proms.mpr ⟨sep_mem_of_definable ((hR.toDefinable1 (M := V) [aleph1In V, fins V, Z]
    (by simp [aleph1In_mem, fins_mem, hZV])).of_iff fun _ _ ↦ Iff.rfl) hZV,
    fun _ h ↦ hZs (ZFSet.sep_subset h), hull_isPromise (fun _ h ↦ h) rfl hZV hl hc⟩

/-- The finite sets of nodes at height `β` refining `s` which are not free for any condition in
`D` below `p` with nodes of height at most `β`. -/
def Bad (D p α s β t : ZFSet.{u}) : Prop :=
  α ⊆ β ∧ (∀ c ∈ t, Lev c β) ∧ Above t s ∧ ¬ ∃ q ∈ D, CondLe q p ∧ ∃ b G, q = ZFSet.pair b G ∧
    (∀ e ∈ b, LevLe e β) ∧ Free t b

theorem pureDelta0_bad : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ β t, ρ 0 = ZFSet.pair β t ∧
    Bad (ρ 1) (ρ 2) (ρ 3) (ρ 4) β t) :=
  (PureDelta0.bex_pair 0 ((PureDelta0.subset 5 1).and ((PureDelta0.ball 0
    (pureDelta0_lev 0 2)).and ((pureDelta0_above 0 6).and (PureDelta0.bex 3
      ((pureDelta0_condLe 0 5).and (PureDelta0.bex_pair 0 ((PureDelta0.ball 1
        (pureDelta0_levLe 0 5)).and (pureDelta0_free 3 1))))).not)))).of_iff fun _ ↦ Iff.rfl

/-- **The main lemma.** A dense set of the submodel is met below `p` by a condition of the
submodel for which finitely many given branches remain free. -/
theorem Fusable.exists_free_extension (hfu : Fusable P) (hK : Model V θ K) (hP : nodes V ∈ K)
    (hpP : p ∈ P.P) (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ P.P) (hD : P.IsDense D)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a) :
    ∃ q ∈ D, q ∈ K ∧ P.Le q p ∧ ∀ b G, q = ZFSet.pair b G → Free B b := by
  have hp := hfu.subset hpP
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
  have hZK : Z ∈ K := hK.sep (Model.prod_mem hK h1K hFK) pureDelta0_bad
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
    obtain ⟨b', G', he, hnf⟩ := hno _ hqD hqK (hfu.le_iff.mpr ⟨hDs hqD, hpP, hqp⟩)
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
  have hne := cut_mem_hull hK hP hZK hB hBf hBT hαδ hBZ
  have hp' := insert_promise hp hhull ⟨_, hne⟩ hα fun β hβ hαβ r hr hrZ ↦
    hsa.above hl (fun c hc ↦ (mem_cut.mp hc).2.1) (mem_fins.mp hr).1
      (hZ.mp (mem_hull.mp hrZ).1).2.2.2.1
  obtain ⟨F', hF', hFF', Y, hY, hYh⟩ := hfu.insert hpP hp'
  obtain ⟨q, hqD, hqp⟩ := hD _ hF'
  obtain ⟨hq, -, hqp⟩ := hfu.le_iff.mp hqp
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds (hfu.subset hq)
  obtain ⟨-, -, -, -, β, hβ, hbl, hbs⟩ := pair_mem_conds.mp (hfu.subset hq)
  obtain ⟨hab, hFG⟩ := condLe_pair.mp hqp
  obtain ⟨r, -, hrZ, -, hrf⟩ := hbs _ (hFG hY) ∅ empty_mem_fins
  exact (hZ.mp (mem_hull.mp (hYh hrZ)).1).2.2.2.2 ⟨_, hqD, condLe_pair.mpr ⟨hab, fun _ h ↦
    hFG (hFF' h)⟩, b, G, rfl, hbl, hrf⟩

/-- The main lemma for the poset of all conditions. -/
theorem exists_free_extension (hK : Model V θ K) (hP : conds V ∈ K) (hp : p ∈ conds V)
    (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ conds V) (hD : (treePoset V).IsDense D)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a) :
    ∃ q ∈ D, q ∈ K ∧ (treePoset V).Le q p ∧ ∀ b G, q = ZFSet.pair b G → Free B b :=
  fusable_treePoset.exists_free_extension hK (model_nodes_mem hK hP) hp hpK hDK hDs hD hBf hB hBT
    hfree

end TopologyByExample.Forcing.TreePoset
