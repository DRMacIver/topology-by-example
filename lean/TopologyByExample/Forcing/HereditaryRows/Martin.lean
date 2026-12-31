/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Colouring
public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.Preservation.Chains
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.CoherentTree.Specialise
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Extension.ReadName
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.Names.Pools
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Free and bounded sets after forcing with a coherent Souslin tree

Let `S` be a coherent Souslin tree for which Martin's axiom at `ℵ₁` holds. After forcing with `S`,
for each relation `R` on `ω₁` there is an uncountable set which is free for `R` or all of whose
finite subsets have upper bounds for `R`.

Suppose that a node `s₀` of the branch `b` forces that no uncountable set has all these upper
bounds. Consider the pairs `(s, β)` where `s` is a minimal node above `s₀` which decides `R` up to
`β` and decides which finite subsets of `β` have upper bounds. Let `(s, β)` be below `(t, γ)` if `β
< γ`, `s ⊆ t` and `t` forces that `R` holds for `β` and `γ`. In every extension by a branch the
predecessors of each pair form a countable set, and a set of pairs is countable if its finite
subsets have upper bounds: otherwise its nodes determine a branch, and in the extension by this
branch the ordinals of the pairs form an uncountable set whose finite subsets have upper bounds for
`R`. So Martin's axiom for `S` colours the pairs with countably many colours, each of them free. In
the extension by `b` one of the colours occurs at uncountably many ordinals, and these form a set
which is free for `R`.

* `freeOrBoundedIn_extend`: the statement after forcing with `S`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

section Code

variable (S κ F E s₀ : ZFSet.{u})

/-- The node `s` forces that the finite set `c` has an upper bound. -/
private def Bounds (s c : ZFSet.{u}) : Prop :=
  ∃ γ ∈ κ, ∀ α ∈ c, α ∈ γ ∧ ZFSet.pair s (ZFSet.pair α γ) ∈ E

/-- The node `s` decides the relation on the ordinals up to `β` and the existence of upper bounds of
the finite subsets of `β`. -/
private def Dec (s β : ZFSet.{u}) : Prop :=
  s₀ ⊆ s ∧ β ⊆ dom s ∧ (∀ α ∈ κ, ∀ γ ∈ κ, α ⊆ β → γ ⊆ β →
    ZFSet.pair s (ZFSet.pair α γ) ∈ E ∨ ∀ t ∈ S, s ⊆ t → ZFSet.pair t (ZFSet.pair α γ) ∉ E) ∧
    ∀ c ∈ F, c ⊆ β → Bounds κ E s c ∨ ∀ t ∈ S, s ⊆ t → ¬Bounds κ E t c

/-- Pairs of a minimal deciding node and an ordinal. -/
private def nodes : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s ∈ S, ∃ β ∈ κ, x = ZFSet.pair s β ∧ Dec S κ F E s₀ s β ∧
    ∀ t ∈ S, t ⊆ s → Dec S κ F E s₀ t β → t = s) (ZFSet.prod S κ)

/-- The relation between these pairs. -/
private def order : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ β ∈ κ, ∃ s' ∈ S, ∃ β' ∈ κ, ∃ x ∈ nodes S κ F E s₀,
    ∃ y ∈ nodes S κ F E s₀, z = ZFSet.pair x y ∧ x = ZFSet.pair s β ∧ y = ZFSet.pair s' β' ∧
      β ∈ β' ∧ s ⊆ s' ∧ ZFSet.pair s' (ZFSet.pair β β') ∈ E)
    (ZFSet.prod (nodes S κ F E s₀) (nodes S κ F E s₀))

variable {S κ F E s₀} {s t s' β β' x y : ZFSet.{u}}

private theorem mem_nodes : ZFSet.pair s β ∈ nodes S κ F E s₀ ↔ s ∈ S ∧ β ∈ κ ∧
    Dec S κ F E s₀ s β ∧ ∀ t ∈ S, t ⊆ s → Dec S κ F E s₀ t β → t = s := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨hs, hβ, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hβ⟩, s, hs, β, hβ, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

private theorem nodes_cases (h : x ∈ nodes S κ F E s₀) : ∃ s β, x = ZFSet.pair s β :=
  let ⟨_, s, _, β, _, h, _⟩ := ZFSet.mem_sep.mp h
  ⟨s, β, h⟩

private theorem mem_order : ZFSet.pair (ZFSet.pair s β) (ZFSet.pair s' β') ∈ order S κ F E s₀ ↔
    ZFSet.pair s β ∈ nodes S κ F E s₀ ∧ ZFSet.pair s' β' ∈ nodes S κ F E s₀ ∧
      β ∈ β' ∧ s ⊆ s' ∧ ZFSet.pair s' (ZFSet.pair β β') ∈ E := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, ha, b, hb, a', ha', b', hb', x, hx, y, hy, he, hx', hy',
    h⟩ ↦ ?_, fun ⟨h, h', hr⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h, h'⟩, s, (mem_nodes.mp h).1, β,
      (mem_nodes.mp h).2.1, s', (mem_nodes.mp h').1, β', (mem_nodes.mp h').2.1, _, h, _, h', rfl,
      rfl, rfl, hr⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy'
  exact ⟨hx, hy, h⟩

private theorem order_cases (h : ZFSet.pair x y ∈ order S κ F E s₀) :
    ∃ s β s' β', x = ZFSet.pair s β ∧ y = ZFSet.pair s' β' := by
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
  obtain ⟨s, β, h⟩ := nodes_cases hx
  obtain ⟨s', β', h'⟩ := nodes_cases hy
  exact ⟨s, β, s', β', h, h'⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem bounds_def (hκ : κ ∈ M) (hE : E ∈ M) : Definable2 M (Bounds κ E) :=
  (DefinablePred.bex_const trans hκ (DefinablePred.ball trans 2
    ((DefinablePred.mem nonempty 0 1).and (triple_def hE 2 0 1)))).of_iff fun _ _ ↦ Iff.rfl

private theorem dec_def (hS : S ∈ M) (hκ : κ ∈ M) (hF : F ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    Definable2 M (Dec S κ F E s₀) := by
  have hsub : DefinablePred M (fun ρ ↦ s₀ ⊆ ρ 0) :=
    ((PureDelta0.subset 1 0).toDefinable1 (M := M) [s₀] (by simp [hs₀])).of_iff fun _ _ ↦ Iff.rfl
  have hB := bounds_def hκ hE
  have h1 : DefinablePred M (fun ρ ↦ ∀ α ∈ κ, ∀ γ ∈ κ, α ⊆ ρ 1 → γ ⊆ ρ 1 →
      ZFSet.pair (ρ 0) (ZFSet.pair α γ) ∈ E ∨ ∀ t ∈ S, ρ 0 ⊆ t →
        ZFSet.pair t (ZFSet.pair α γ) ∉ E) :=
    (DefinablePred.ball_const trans hκ (DefinablePred.ball_const trans hκ
      ((PureDelta0.subset 1 3).toDefinablePred.imp ((PureDelta0.subset 0 3).toDefinablePred.imp
        ((triple_def hE 2 1 0).or (DefinablePred.ball_const trans hS
          ((PureDelta0.subset 3 0).toDefinablePred.imp (triple_def hE 0 2 1).not))))))).of_iff
            fun _ _ ↦ Iff.rfl
  have h2 : DefinablePred M (fun ρ ↦ ∀ c ∈ F, c ⊆ ρ 1 → Bounds κ E (ρ 0) c ∨ ∀ t ∈ S, ρ 0 ⊆ t →
      ¬Bounds κ E t c) :=
    (DefinablePred.ball_const trans hF ((PureDelta0.subset 0 2).toDefinablePred.imp
      ((hB.reindex (fun | 0 => 1 | _ => 0)).or (DefinablePred.ball_const trans hS
        ((PureDelta0.subset 2 0).toDefinablePred.imp
          (hB.reindex (fun | 0 => 0 | _ => 1)).not))))).of_iff fun _ _ ↦ Iff.rfl
  exact (hsub.and ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).toDefinablePred.and
    (h1.and h2))).of_iff fun _ _ ↦ Iff.rfl

private theorem nodes_mem (hS : S ∈ M) (hκ : κ ∈ M) (hF : F ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    nodes S κ F E s₀ ∈ M := by
  have hd := dec_def hS hκ hF hE hs₀
  exact sep_mem_of_definable ((DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
    ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
      ((hd.reindex (fun | 0 => 1 | _ => 0)).and (DefinablePred.ball_const trans hS
        ((PureDelta0.subset 0 2).toDefinablePred.imp ((hd.reindex (fun | 0 => 0 | _ => 1)).imp
          (PureDelta0.eq 0 2).toDefinablePred))))))).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hS hκ)

private theorem order_mem (hS : S ∈ M) (hκ : κ ∈ M) (hF : F ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    order S κ F E s₀ ∈ M := by
  have hX := nodes_mem hS hκ hF hE hs₀
  exact sep_mem_of_definable ((DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
    (DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
      (DefinablePred.bex_const trans hX (DefinablePred.bex_const trans hX
        ((Delta0Pred.isPair trans nonempty 1 0 6).toDefinable.and
          ((Delta0Pred.isPair trans nonempty 5 4 1).toDefinable.and
            ((Delta0Pred.isPair trans nonempty 3 2 0).toDefinable.and
              ((DefinablePred.mem nonempty 4 2).and ((PureDelta0.subset 5 3).toDefinablePred.and
                (triple_def hE 3 4 2)))))))))))).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hX hX)

end Code

/-- A relation in the ground model which determines a relation `R b` on `ω₁` from each branch `b`,
and a node which forces that no uncountable set is bounded for `R b`. -/
structure BoundReading (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (E s₀ : ZFSet.{u}) (R : Set ZFSet.{u} → ZFSet.{u}) :
    Prop where
  mem : E ∈ N.carrier
  node : s₀ ∈ S
  mono : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ z, ZFSet.pair s z ∈ E → ZFSet.pair t z ∈ E
  read : ∀ b, IsGeneric (souslinTreePoset S hS hT) b → ∀ α ∈ aleph1In N.carrier,
    ∀ β ∈ aleph1In N.carrier,
      (ZFSet.pair α β ∈ R b ↔ ∃ s ∈ b, ZFSet.pair s (ZFSet.pair α β) ∈ E)
  small : ∀ b (hb : IsGeneric (souslinTreePoset S hS hT) b), s₀ ∈ b →
    ∀ A ∈ (N.extend _ hb).carrier, A ⊆ aleph1In N.carrier →
      BoundedSetIn (N.extend _ hb).carrier (aleph1In N.carrier) (R b) A →
        IsCountableIn (N.extend _ hb).carrier A

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

private theorem exists_reading (hb : IsGeneric (souslinTreePoset S hS hT) b) {R₀ : ZFSet.{u}}
    (hR₀ : R₀ ∈ (N.extend _ hb).carrier)
    (hno : ∀ A ∈ (N.extend _ hb).carrier, A ⊆ aleph1In N.carrier →
      ¬ IsCountableIn (N.extend _ hb).carrier A →
        (∃ i ∈ A, ∃ j ∈ A, i ∈ j ∧ ZFSet.pair i j ∈ R₀) ∧
        ¬ BoundedSetIn (N.extend _ hb).carrier (aleph1In N.carrier) R₀ A) :
    ∃ E s₀ R, BoundReading N hS hT E s₀ R ∧ s₀ ∈ b ∧ R b = R₀ ∧
      ∀ G, ∀ hG : IsGeneric (souslinTreePoset S hS hT) G, s₀ ∈ G →
        ∀ A ∈ (N.extend _ hG).carrier, A ⊆ aleph1In N.carrier →
          ¬ IsCountableIn (N.extend _ hG).carrier A →
            ∃ i ∈ A, ∃ j ∈ A, i ∈ j ∧ ZFSet.pair i j ∈ R G := by
  let P := souslinTreePoset S hS hT
  have ho := aleph1In_mem (M := N.carrier)
  obtain ⟨σ, hσ, ht, rfl⟩ := hR₀
  have h := (cone% P [d := (⟨σ, hσ, ht⟩ : P.Name), k := P.checkName ho] in V =>
    ∀ A ∈ V, A ⊆ k → ¬ IsCountableIn V A →
      (∃ i ∈ A, ∃ j ∈ A, i ∈ j ∧ ZFSet.pair i j ∈ d) ∧
      ¬ (∀ c ∈ V, (c ⊆ A ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn V c n) →
        ∃ j ∈ k, ∀ i ∈ c, i ∈ j ∧ ZFSet.pair i j ∈ d)) hb
  simp only [forcing_simps] at h
  obtain ⟨s₀, hs₀, hf⟩ := h hno
  obtain ⟨E, hE, hm, he⟩ := P.exists_decisions_of_name hσ ht (prod_mem ho ho)
  refine ⟨E, s₀, fun G ↦ val G σ, ⟨hE, hb.subset hs₀, fun s hs t ht h z ↦
    hm s t z ((souslinTreePoset_le_iff hS hT).mpr ⟨ht, hs, h⟩),
    fun G hG _ hi _ hj ↦ he _ hG _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩),
    fun G hG hs A ha hao hb ↦ by_contra fun hn ↦ (hf G hG hs A ha hao hn).2 hb⟩, hs₀, rfl,
    fun G hG hs A ha hao hn ↦ (hf G hG hs A ha hao hn).1⟩

namespace BoundReading

variable {E s₀ : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}} (r : BoundReading N hS hT E s₀ R)
include r

/-- The finite sets of countable ordinals. -/
private abbrev F (_ : BoundReading N hS hT E s₀ R) := finSubsetsIn N.carrier (aleph1In N.carrier)

/-- The nodes of the auxiliary relation. -/
private abbrev X (r : BoundReading N hS hT E s₀ R) := nodes S (aleph1In N.carrier) r.F E s₀

/-- The auxiliary relation. -/
private abbrev D (r : BoundReading N hS hT E s₀ R) := order S (aleph1In N.carrier) r.F E s₀

variable {s t s' β β' α γ c : ZFSet.{u}}

local notation "Decides" => Dec S (aleph1In N.carrier) (finSubsetsIn N.carrier
  (aleph1In N.carrier)) E s₀

private theorem bounds_mono (hs : s ∈ S) (ht : t ∈ S) (h : s ⊆ t)
    (hc : Bounds (aleph1In N.carrier) E s c) : Bounds (aleph1In N.carrier) E t c :=
  let ⟨γ, hγ, h'⟩ := hc
  ⟨γ, hγ, fun α hα ↦ ⟨(h' α hα).1, r.mono s hs t ht h _ (h' α hα).2⟩⟩

private theorem dec_mono (hs : s ∈ S) (ht : t ∈ S) (h : s ⊆ t) (hβ : β' ⊆ β)
    (hd : Decides s β) : Decides t β' := by
  obtain ⟨h₀, h₁, h₂, h₃⟩ := hd
  refine ⟨fun _ hx ↦ h (h₀ hx), fun ξ hξ ↦ ?_, fun α hα γ hγ hαβ hγβ ↦ ?_, fun c hc hcβ ↦ ?_⟩
  · obtain ⟨c, hc⟩ := mem_dom.mp (h₁ (hβ hξ))
    exact mem_dom.mpr ⟨c, h hc⟩
  · refine (h₂ α hα γ hγ (fun _ h ↦ hβ (hαβ h)) fun _ h ↦ hβ (hγβ h)).imp (r.mono s hs t ht h _)
      fun h' w hw htw ↦ h' w hw fun _ hx ↦ htw (h hx)
  · exact (h₃ c hc fun _ h ↦ hβ (hcβ h)).imp (r.bounds_mono hs ht h)
      fun h' w hw htw ↦ h' w hw fun _ hx ↦ htw (h hx)

private theorem dec_read (hb : IsGeneric (souslinTreePoset S hS hT) b) (hs : s ∈ b)
    (hd : Decides s β) (hα : α ∈ aleph1In N.carrier) (hγ : γ ∈ aleph1In N.carrier)
    (hαβ : α ⊆ β) (hγβ : γ ⊆ β) :
    ZFSet.pair α γ ∈ R b ↔ ZFSet.pair s (ZFSet.pair α γ) ∈ E := by
  rw [r.read b hb α hα γ hγ]
  refine ⟨fun ⟨t, ht, h⟩ ↦ (hd.2.2.1 α hα γ hγ hαβ hγβ).resolve_right fun hn ↦ ?_,
    fun h ↦ ⟨s, hs, h⟩⟩
  rcases (isBranch_of_isGeneric hS hT hb).chain s hs t ht with h' | h'
  · exact hn t (hb.subset ht) h' h
  exact hn s (hb.subset hs) (fun _ h ↦ h) (r.mono t (hb.subset ht) s (hb.subset hs) h' _ h)

omit r in
private theorem ord (hβ : β ∈ aleph1In N.carrier) : ZFSet.IsOrdinal β := isOrdinal_aleph1In.mem hβ

/-- Minimal deciding nodes increase with the ordinal. -/
private theorem sub_of_le (hs : ZFSet.pair s β ∈ r.X) (hs' : s' ∈ S) (hd : Decides s' β')
    (hβ : β ⊆ β') (h : s ⊆ s' ∨ s' ⊆ s) : s ⊆ s' := by
  rcases h with h | h
  · exact h
  rw [(mem_nodes.mp hs).2.2.2 s' hs' h (r.dec_mono hs' hs' (fun _ h ↦ h) hβ hd)]

private theorem order_of_mem (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hs : ZFSet.pair s β ∈ r.X) (hs' : ZFSet.pair s' β' ∈ r.X) (hsb : s ∈ b) (hsb' : s' ∈ b)
    (hββ : β ∈ β') (h : ZFSet.pair β β' ∈ R b) :
    ZFSet.pair (ZFSet.pair s β) (ZFSet.pair s' β') ∈ r.D := by
  obtain ⟨-, hβ, -⟩ := mem_nodes.mp hs
  obtain ⟨hsS', hβ', hd', -⟩ := mem_nodes.mp hs'
  have hsub := (ord hβ').isTransitive _ hββ
  exact mem_order.mpr ⟨hs, hs', hββ, r.sub_of_le hs hsS' hd' hsub
    ((isBranch_of_isGeneric hS hT hb).chain s hsb s' hsb'),
      (r.dec_read hb hsb' hd' hβ hβ' hsub fun _ h ↦ h).mp h⟩

omit r in
/-- A generic filter through a given node. -/
private theorem exists_filter (hs : s ∈ S) :
    ∃ b, IsGeneric (souslinTreePoset S hS hT) b ∧ ∀ t ∈ S, t ⊆ s → t ∈ b := by
  obtain ⟨b, hb, hsb⟩ := exists_generic N (souslinTreePoset S hS hT) hs
  exact ⟨b, hb, fun t ht h ↦ (isBranch_of_isGeneric hS hT hb).down s hsb t ht h⟩

omit r in
include hS hT in
/-- Nodes below one node are comparable. -/
private theorem comparable (ht : t ∈ S) (hs' : s' ∈ S) (hs : s ∈ S) (h : t ⊆ s) (h' : s' ⊆ s) :
    t ⊆ s' ∨ s' ⊆ t := by
  obtain ⟨b, hb, hbt⟩ := exists_filter (hS := hS) (hT := hT) hs
  exact (isBranch_of_isGeneric hS hT hb).chain t (hbt t ht h) s' (hbt s' hs' h')

/-- A minimal deciding node is determined by the ordinal and a node above it. -/
private theorem eq_of_below (hs : ZFSet.pair s β ∈ r.X) (hs' : ZFSet.pair s' β ∈ r.X) (ht : t ∈ S)
    (h : s ⊆ t) (h' : s' ⊆ t) : s = s' := by
  obtain ⟨hsS, -, hd, -⟩ := mem_nodes.mp hs
  obtain ⟨hsS', -, hd', -⟩ := mem_nodes.mp hs'
  have hc := comparable (hS := hS) (hT := hT) hsS hsS' ht h h'
  have h₁ := r.sub_of_le hs hsS' hd' (fun _ h ↦ h) hc
  have h₂ := r.sub_of_le hs' hsS hd (fun _ h ↦ h) hc.symm
  exact ZFSet.ext fun z ↦ ⟨fun h ↦ h₁ h, fun h ↦ h₂ h⟩

omit r in
private theorem F_mem : finSubsetsIn N.carrier (aleph1In N.carrier) ∈ N.carrier :=
  finSubsetsIn_mem aleph1In_mem

private theorem X_mem : r.X ∈ N.carrier :=
  nodes_mem hS aleph1In_mem F_mem r.mem (N.model.trans hS r.node)

private theorem D_mem : r.D ∈ N.carrier :=
  order_mem hS aleph1In_mem F_mem r.mem (N.model.trans hS r.node)

/-- A set is countable in an extension by a branch if its finite subsets have upper bounds. -/
private theorem bounded_countable (hc : Coherent S)
    (hb : IsGeneric (souslinTreePoset S hS hT) b) {C : ZFSet.{u}}
    (hC : C ∈ (N.extend _ hb).carrier) (hCX : C ⊆ r.X)
    (hbd : ∀ c : Set ZFSet.{u}, c.Finite → c.Nonempty → (∀ x ∈ c, x ∈ C) →
      ∃ y ∈ r.X, ∀ x ∈ c, ZFSet.pair x y ∈ r.D) :
    IsCountableIn (N.extend _ hb).carrier C := by
  let K := (N.extend _ hb).carrier
  let κ := aleph1In N.carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  have hκ : κ ∈ K := hNK aleph1In_mem
  have hSK : S ∈ K := hNK hS
  let C' := ZFSet.sep (fun β ↦ ∃ s ∈ S, ZFSet.pair s β ∈ C) κ
  have hC' : C' ∈ K := sep_mem_of_definable (by zfdef) hκ
  -- two pairs have nodes below one node
  have htwo {s β s' β'} (h : ZFSet.pair s β ∈ C) (h' : ZFSet.pair s' β' ∈ C) :
      ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t := by
    obtain ⟨y, hy, hxy⟩ := hbd {ZFSet.pair s β, ZFSet.pair s' β'} (Set.toFinite _) ⟨_, .inl rfl⟩
      (by rintro _ (rfl | rfl) <;> assumption)
    obtain ⟨t, γ, rfl⟩ := nodes_cases hy
    exact ⟨t, (mem_nodes.mp hy).1, (mem_order.mp (hxy _ (.inl rfl))).2.2.2.1,
      (mem_order.mp (hxy _ (.inr rfl))).2.2.2.1⟩
  have hinj : IsCountableIn K C' → IsCountableIn K C := fun h ↦ by
    refine SouslinPair.countable_of_relation hC hC' h
      (R := fun x β ↦ ∃ s ∈ S, x = ZFSet.pair s β) (by zfdef) (fun x hx ↦ ?_) ?_
    · obtain ⟨s, β, rfl⟩ := nodes_cases (hCX hx)
      obtain ⟨hs, hβ, -⟩ := mem_nodes.mp (hCX hx)
      exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, s, hs, hx⟩, s, hs, rfl⟩
    rintro _ hx _ hy β - ⟨s, -, rfl⟩ ⟨s', -, rfl⟩
    obtain ⟨t, ht, h, h'⟩ := htwo hx hy
    rw [r.eq_of_below (hCX hx) (hCX hy) ht h h']
  by_contra hu
  have hu' : ¬ IsCountableIn K C' := fun h ↦ hu (hinj h)
  have hcof (α) (hα : α ∈ κ) : ∃ s β, ZFSet.pair s β ∈ C ∧ α ∈ β := by
    obtain ⟨β, hβ, hαβ⟩ := unbounded_of_uncountable_aleph1 hC' (h1.symm ▸ ZFSet.sep_subset) hu' α
      (h1.symm ▸ hα)
    obtain ⟨-, s, -, h⟩ := ZFSet.mem_sep.mp hβ
    exact ⟨s, β, h, hαβ⟩
  let B := ZFSet.sep (fun t ↦ ∃ s ∈ S, ∃ β ∈ κ, ZFSet.pair s β ∈ C ∧ t ⊆ s) S
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hSK
    (DefinablePred.bex_const trans hκ ((Delta0Pred.pair_mem_const trans nonempty hC 1 0).toDefinable
      |>.and (PureDelta0.subset 2 1).toDefinablePred))).of_iff fun _ _ ↦ Iff.rfl) hSK
  have hCs {s β} (h : ZFSet.pair s β ∈ C) : s ∈ S ∧ β ∈ κ ∧ Decides s β :=
    let ⟨a, b, c, _⟩ := mem_nodes.mp (hCX h)
    ⟨a, b, c⟩
  have hcmp {s β s' β'} (h : ZFSet.pair s β ∈ C) (h' : ZFSet.pair s' β' ∈ C) :
      s ⊆ s' ∨ s' ⊆ s := by
    obtain ⟨t, ht, h2, h2'⟩ := htwo h h'
    exact comparable (hS := hS) (hT := hT) (hCs h).1 (hCs h').1 ht h2 h2'
  have hbr : IsBranch N.carrier S {t | t ∈ B} := by
    refine ⟨fun s hs ↦ (ZFSet.mem_sep.mp hs).1, fun t ht t' ht' ↦ ?_, fun t ht t' ht' h ↦ ?_,
      fun α hα ↦ ?_⟩
    · obtain ⟨ht, s, hs, β, -, h, hts⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨ht', s', hs', β', -, h', hts'⟩ := ZFSet.mem_sep.mp ht'
      rcases hcmp h h' with hc | hc
      · exact comparable (hS := hS) (hT := hT) ht ht' hs' (fun _ hx ↦ hc (hts hx)) hts'
      exact comparable (hS := hS) (hT := hT) ht ht' hs hts fun _ hx ↦ hc (hts' hx)
    · obtain ⟨-, s, hs, β, hβ, hsβ, hts⟩ := ZFSet.mem_sep.mp ht
      exact ZFSet.mem_sep.mpr ⟨ht', s, hs, β, hβ, hsβ, fun _ hx ↦ hts (h hx)⟩
    obtain ⟨s, β, h, hαβ⟩ := hcof α hα
    obtain ⟨hs, hβ, hd⟩ := hCs h
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, s, hs, β, hβ, h, fun _ h ↦ h⟩, fun _ hx ↦
      hd.2.1 ((ord hβ).isTransitive _ hαβ hx)⟩
  have hg := hbr.isGeneric hS hT
  have hsub := extend_subset_of_branch N hS hT hc hb hg hB fun z ↦ Iff.rfl
  have hgB : genericSet (souslinTreePoset S hS hT) {t | t ∈ B} = B :=
    ZFSet.ext fun z ↦ mem_genericSet hg.subset
  have hsub' : (N.extend _ hg).carrier ⊆ K :=
    genericExtension_subset_of_mem _ hg.subset hNK (hgB.symm ▸ hB : _ ∈ K)
  have hin {s β} (h : ZFSet.pair s β ∈ C) : s ∈ B := by
    obtain ⟨hs, hβ, -⟩ := hCs h
    exact ZFSet.mem_sep.mpr ⟨hs, s, hs, β, hβ, h, fun _ h ↦ h⟩
  have hz : (∅ : ZFSet.{u}) ∈ κ := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨s, β, h, -⟩ := hcof ∅ hz
  obtain ⟨f, hf, hfi⟩ := r.small _ hg (hbr.down s (hin h) _ r.node (hCs h).2.2.1) C' (hsub hC')
    ZFSet.sep_subset fun c hcK hc ↦ by
      obtain ⟨hcC, hcf⟩ := (finitePartIn_iff hcK).mp hc
      choose! i hi hic using fun α (hα : α ∈ c) ↦ (ZFSet.mem_sep.mp (hcC hα)).2
      have hcκ : c ⊆ κ := fun α hα ↦ (ZFSet.mem_sep.mp (hcC hα)).1
      -- a pair in `C` whose node decides whether `c` has an upper bound
      obtain ⟨hcN, hcfin⟩ : c ∈ N.carrier ∧ IsFiniteIn N.carrier c := by
        obtain ⟨a, ha, haf, hac⟩ := exists_isFiniteIn_of_finite hcf fun x hx ↦
          N.model.trans aleph1In_mem (hcκ hx)
        obtain rfl : a = c := ZFSet.ext hac
        exact ⟨ha, haf⟩
      obtain ⟨β, hβ, hcβ⟩ := exists_bound_of_isCountableIn_aleph1 hcN hcκ
        (isCountableIn_of_isFiniteIn hcN hcfin)
      obtain ⟨s, γ, hsγ, hβγ⟩ := hcof β hβ
      obtain ⟨hs, hγ, hd⟩ := hCs hsγ
      obtain ⟨y, hy, hxy⟩ := hbd (insert (ZFSet.pair s γ) ((fun α ↦ ZFSet.pair (i α) α) ''
        {x | x ∈ c})) ((hcf.image _).insert _) (Set.insert_nonempty _ _) (by
          rintro _ (rfl | ⟨α, hα, rfl⟩)
          exacts [hsγ, hic α hα])
      obtain ⟨t, δ, rfl⟩ := nodes_cases hy
      obtain ⟨ht, hδ, -⟩ := mem_nodes.mp hy
      have hst := (mem_order.mp (hxy _ (.inl rfl))).2.2.2.1
      have hct : Bounds κ E t c := ⟨δ, hδ, fun α hα ↦
        let h := (mem_order.mp (hxy _ (.inr ⟨α, hα, rfl⟩))).2.2
        ⟨h.1, h.2.2⟩⟩
      obtain ⟨η, hη, h⟩ := (hd.2.2.2 c ((mem_finSubsetsIn aleph1In_mem).mpr ⟨hcN, hcκ, hcfin⟩)
        fun α hα ↦ (ord hγ).isTransitive _ hβγ (hcβ α hα)).resolve_right fun h ↦ h t ht hst hct
      exact ⟨η, hη, fun α hα ↦ ⟨(h α hα).1,
        (r.read _ hg α (hcκ hα) η hη).mpr ⟨s, hin hsγ, (h α hα).2⟩⟩⟩
  exact hu' ⟨f, hsub' hf, hfi⟩

/-- The auxiliary relation has countable sets of predecessors and countable bounded sets in every
extension by a branch. -/
private theorem thin (hc : Coherent S) (hb : IsGeneric (souslinTreePoset S hS hT) b) :
    BoundedThin (N.extend _ hb).carrier r.X r.D := by
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  refine ⟨fun y hy ↦ ?_, fun C hC hCX h ↦ r.bounded_countable hc hb hC hCX h⟩
  obtain ⟨t, γ, rfl⟩ := nodes_cases hy
  obtain ⟨ht, hγ, -⟩ := mem_nodes.mp hy
  have hyN := N.model.trans r.X_mem hy
  have hγN := N.model.trans aleph1In_mem hγ
  have hDN := r.D_mem
  have hP : ZFSet.sep (fun x ↦ ZFSet.pair x (ZFSet.pair t γ) ∈ r.D) r.X ∈ N.carrier :=
    sep_mem_of_definable (by zfdef) r.X_mem
  obtain ⟨f, hf, hfi⟩ : IsCountableIn N.carrier
      (ZFSet.sep (fun x ↦ ZFSet.pair x (ZFSet.pair t γ) ∈ r.D) r.X) := by
    refine SouslinPair.countable_of_relation hP hγN (isCountableIn_of_mem_aleph1In hγ)
      (R := fun x β ↦ ∃ s ∈ S, x = ZFSet.pair s β) (by zfdef) (fun x hx ↦ ?_) ?_
    · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨s, β, rfl⟩ := nodes_cases hx
      exact ⟨β, (mem_order.mp h).2.2.1, s, (mem_nodes.mp hx).1, rfl⟩
    rintro _ hx _ hx' β - ⟨s, -, rfl⟩ ⟨s', -, rfl⟩
    obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hx', h'⟩ := ZFSet.mem_sep.mp hx'
    rw [r.eq_of_below hx hx' ht (mem_order.mp h).2.2.2.1 (mem_order.mp h').2.2.2.1]
  exact ⟨f, hNK hf, hfi⟩

/-- Every branch contains a minimal node deciding the relation up to a given ordinal. -/
private theorem exists_node (hb : IsGeneric (souslinTreePoset S hS hT) b) (h₀ : s₀ ∈ b)
    (hβ : β ∈ aleph1In N.carrier) : ∃ s ∈ b, ZFSet.pair s β ∈ r.X := by
  let κ := aleph1In N.carrier
  have ho : ZFSet.IsOrdinal κ := isOrdinal_aleph1In
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  have hβN := N.model.trans aleph1In_mem hβ
  have hs₀ := N.model.trans hS r.node
  have hE := r.mem
  have hF : IsCountableIn N.carrier (finSubsetsIn N.carrier β) :=
    hasInjectionIn_finSubsetsIn hβN omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_of_mem_aleph1In hβ)
  obtain ⟨s, hs, hd, -⟩ := hb.meets_definable_denseBelow h₀ (Q := fun s ↦ Decides s β)
    (((dec_def hS hκ F_mem hE hs₀).reindex (fun | 0 => 1 | _ => 0)).spec hβN |>.of_iff
      fun _ _ ↦ Iff.rfl) fun q hq hq₀ ↦ by
      obtain ⟨q', hq', hqd, hqq⟩ := hT.2.2.2.2.1 q hq (β ∪ dom q)
        (union_mem_of_isOrdinal ho hβ (hT.isOrdinal_dom hq)) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      have hIc := isCountableIn_insert hβN hβN (isCountableIn_of_mem_aleph1In hβ)
      have hI := insert_mem hβN hβN
      obtain ⟨s', hs', hqs', h⟩ := hT.exists_settling hS (prod_mem hI hI)
        (isCountableIn_prod hI hI hIc hIc) (P := fun z s ↦ ZFSet.pair s z ∈ E)
        ((Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        (fun z _ y hy w hw hyw ↦ r.mono y hy w hw hyw z) hq'
      obtain ⟨s, hs, hss, h'⟩ := hT.exists_settling hS (finSubsetsIn_mem hβN) hF
        (P := fun c s ↦ Bounds κ E s c)
        (((bounds_def hκ hE).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
        (fun c _ y hy w hw hyw ↦ r.bounds_mono hy hw hyw) hs'
      have hqs : q' ⊆ s := fun _ h ↦ hss (hqs' h)
      refine ⟨s, hs, hle.mpr ⟨hs, hq, fun _ h ↦ hqs (hqq h)⟩, fun _ h ↦
        hqs (hqq ((hle.mp hq₀).2.2 h)), fun ξ hξ ↦ ?_, fun α hα γ hγ hαβ hγβ ↦ ?_,
          fun c hc hcβ ↦ ?_⟩
      · obtain ⟨c, hc⟩ := mem_dom.mp (hqd.symm ▸ ZFSet.mem_union.mpr (.inl hξ) : ξ ∈ dom q')
        exact mem_dom.mpr ⟨c, hqs hc⟩
      · have hin {α} (hα : α ∈ κ) (h : α ⊆ β) : α ∈ insert β β := by
          rcases (ord hα).mem_trichotomous (ord hβ) with h' | h' | h'
          · exact ZFSet.mem_insert_of_mem _ h'
          · exact h' ▸ ZFSet.mem_insert _ _
          exact (ZFSet.mem_irrefl _ (h h')).elim
        exact (h _ (ZFSet.pair_mem_prod.mpr ⟨hin hα hαβ, hin hγ hγβ⟩)).imp
          (r.mono s' hs' s hs hss _) fun h t ht hst ↦ h t ht fun _ hx ↦ hst (hss hx)
      · obtain ⟨hcN, -, hcf⟩ := (mem_finSubsetsIn aleph1In_mem).mp hc
        exact h' c ((mem_finSubsetsIn hβN).mpr ⟨hcN, hcβ, hcf⟩)
  -- take such a node of least length
  obtain ⟨m, ⟨hm, hmd⟩, hmin⟩ := (InvImage.wf (fun s : ZFSet.{u} ↦ dom s)
    ZFSet.mem_wf).has_min {s | s ∈ b ∧ Decides s β} ⟨s, hs, hd⟩
  refine ⟨m, hm, mem_nodes.mpr ⟨hb.subset hm, hβ, hmd, fun t ht h htd ↦ ?_⟩⟩
  have hbr := isBranch_of_isGeneric hS hT hb
  have hn := hmin t ⟨hbr.down m hm t ht h, htd⟩
  have hds : dom m ⊆ dom t := by
    rcases (ord (hT.isOrdinal_dom ht)).mem_trichotomous (ord (hT.isOrdinal_dom (hb.subset hm)))
      with h' | h' | h'
    · exact (hn h').elim
    · exact h' ▸ fun _ h ↦ h
    exact (ord (hT.isOrdinal_dom ht)).isTransitive _ h'
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ h hz, fun hz ↦ ?_⟩
  obtain ⟨μ, -, hmb⟩ := hT.1 m (hb.subset hm)
  obtain ⟨ξ, c, rfl⟩ := (isFunction_of_isFunc hmb).1 z hz
  obtain ⟨c', hc'⟩ := mem_dom.mp (hds (mem_dom.mpr ⟨c, hz⟩))
  rwa [(isFunction_of_isFunc hmb).2 _ _ _ hz (h hc')]

end BoundReading

/-- A counterexample to free or bounded sets gives a relation on a set of
decisions. It keeps all bounded sets countable over every branch, and no
choice of one decision per rank admits an uncountable free set. -/
theorem exists_bounded_decisions (hc : Coherent S) (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (h : ¬ FreeOrBoundedIn (N.extend _ hb).carrier) :
    ∃ X ∈ N.carrier, ∃ D ∈ N.carrier,
      (∀ G, ∀ hG : IsGeneric (souslinTreePoset S hS hT) G,
        BoundedThin (N.extend _ hG).carrier X D) ∧
      (∀ i ∈ aleph1In N.carrier, ∃ s ∈ S, ZFSet.pair s i ∈ X) ∧
      (∀ s i t j, ZFSet.pair (ZFSet.pair s i) (ZFSet.pair t j) ∈ D → i ∈ j) ∧
      ∀ f ∈ N.carrier, (∀ i ∈ aleph1In N.carrier, ∃ s ∈ S,
        apply f i = ZFSet.pair s i ∧ ZFSet.pair s i ∈ X) →
        ∀ A ∈ N.carrier, A ⊆ aleph1In N.carrier → ¬ IsCountableIn N.carrier A →
          ∃ i ∈ A, ∃ j ∈ A, ZFSet.pair (apply f i) (apply f j) ∈ D := by
  have ht := souslinTreePoset_hasCCC S hS hT
  unfold FreeOrBoundedIn at h
  push Not at h
  rw [ccc_aleph1In_eq N _ ht hb] at h
  obtain ⟨R₀, hR₀, hno⟩ := h
  obtain ⟨E, s₀, R, r, h₀, _, hfree⟩ := exists_reading hb hR₀ hno
  refine ⟨r.X, r.X_mem, r.D, r.D_mem, fun G hG ↦ r.thin hc hG,
    fun i hi ↦ ?_, fun _ _ _ _ h ↦ (mem_order.mp h).2.2.1,
    fun f hf he A ha hao hn ↦ ?_⟩
  · obtain ⟨s, hs, h⟩ := r.exists_node hb h₀ hi
    exact ⟨s, hb.subset hs, h⟩
  let W := ZFSet.pairSep (fun i s ↦ apply f i = ZFSet.pair s i) A S
  have hw : W ∈ N.carrier := pairSep_mem (by zfdef) ha hS
  obtain ⟨G, hG, B, hB, hbo, hbn, hread⟩ := Filling.exists_generic_uncountable ht hw
    fun γ hγ ↦ by
      obtain ⟨i, hi, hγi⟩ := unbounded_of_uncountable_aleph1 ha hao hn γ hγ
      obtain ⟨s, hs, hsi, _⟩ := he i (hao hi)
      exact ⟨i, hao hi, s, hs, hγi, pair_mem_pairSep.mpr ⟨hi, hs, hsi⟩⟩
  have read (i) (hi : i ∈ B) : i ∈ A ∧ ∃ s ∈ G, apply f i = ZFSet.pair s i ∧
      ZFSet.pair s i ∈ r.X := by
    obtain ⟨s, hs, h⟩ := hread i hi
    obtain ⟨hiA, _, e⟩ := pair_mem_pairSep.mp h
    obtain ⟨t, _, e', ht⟩ := he i (hbo hi)
    obtain rfl := (ZFSet.pair_inj.mp (e.symm.trans e')).1
    exact ⟨hiA, s, hs, e, ht⟩
  have hs₀ : s₀ ∈ G := by
    rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨i, hi⟩
    · exact (hbn isCountableIn_empty).elim
    obtain ⟨_, s, hs, _, hsi⟩ := read i hi
    exact (isBranch_of_isGeneric hS hT hG).down _ hs _ r.node (mem_nodes.mp hsi).2.2.1.1
  obtain ⟨i, hi, j, hj, hij, hR⟩ := hfree G hG hs₀ B hB hbo hbn
  obtain ⟨hiA, s, hs, ei, hsi⟩ := read i hi
  obtain ⟨hjA, t, ht, ej, htj⟩ := read j hj
  refine ⟨i, hiA, j, hjA, ?_⟩
  rw [ei, ej]
  exact r.order_of_mem hG hsi htj hs ht hij hR

/-- **Free and bounded sets after forcing with `S`.** If `S` is a coherent Souslin tree and Martin's
axiom at `ℵ₁` holds for the posets with a ccc product with `S`, then in the extension by `S` there
is for each relation on `ω₁` an uncountable set which is free or all of whose finite subsets have
upper bounds. -/
theorem freeOrBoundedIn_extend (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hMA : MartinAxiomFor N.carrier (souslinTreePoset S hS hT)) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS hT) b) :
    FreeOrBoundedIn (N.extend _ hb).carrier := by
  intro R₀ hR₀
  let K := (N.extend _ hb).carrier
  let κ := aleph1In N.carrier
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  by_contra hno
  push Not at hno
  rw [h1] at hno
  obtain ⟨E, s₀, R, r, h₀, rfl, _⟩ := exists_reading hb hR₀ hno
  have hκN : κ ∈ N.carrier := aleph1In_mem
  obtain ⟨c, hcN, hcX, hcD⟩ := exists_colouring N hS hT hMA r.X_mem r.D_mem
    (hasInjectionIn_trans r.X_mem (prod_mem hκN hκN) hκN (hasInjectionIn_trans r.X_mem
      (prod_mem hS hκN) (prod_mem hκN hκN) (hasInjectionIn_of_subset r.X_mem ZFSet.sep_subset)
        (hasInjectionIn_prod_map hS hκN hκN hκN (souslinTree_empty_and_inj hS hT).2
          (hasInjectionIn_of_subset hκN fun _ h ↦ h)))
      (hasInjectionIn_card_prod_self hκN isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    (fun x hx ↦ by
      obtain ⟨s, β, rfl⟩ := nodes_cases (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1
      exact ZFSet.mem_irrefl _ (mem_order.mp hx).2.2.1) fun b hb ↦ r.thin hc hb
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have hκ : κ ∈ K := hNK aleph1In_mem
  have hg : genericSet (souslinTreePoset S hS hT) b ∈ K :=
    genericSet_mem_genericExtension _ hb.toIsFilter
  have hgm {z} : z ∈ genericSet (souslinTreePoset S hS hT) b ↔ z ∈ b := mem_genericSet hb.subset
  have hXK := hNK r.X_mem
  have hcK := hNK hcN
  have hR : Definable2 K (fun β n ↦ ∃ s ∈ genericSet (souslinTreePoset S hS hT) b, ∃ x ∈ r.X,
      x = ZFSet.pair s β ∧ ZFSet.pair x n ∈ c) := by zfdef
  obtain ⟨n, hn, hu⟩ := exists_uncountable_class hκ omega_mem isCountableIn_omega
    (h1 ▸ not_isCountableIn_aleph1In (M := K)) hR fun β hβ ↦ by
      obtain ⟨s, hs, h⟩ := r.exists_node hb h₀ hβ
      obtain ⟨n, hn, hc⟩ := hcX _ h
      exact ⟨n, hn, s, hgm.mpr hs, _, h, rfl, hc⟩
  obtain ⟨α, hα, β, hβ, hαβ, hRαβ⟩ := (hno _ (sep_mem_of_definable
    (((hR.reindex (fun | 0 => 1 | _ => 0)).spec (trans omega_mem hn)).of_iff fun _ _ ↦ Iff.rfl) hκ)
      ZFSet.sep_subset hu).1
  obtain ⟨-, s, hs, _, hx, rfl, hc⟩ := ZFSet.mem_sep.mp hα
  obtain ⟨-, s', hs', _, hy, rfl, hc'⟩ := ZFSet.mem_sep.mp hβ
  exact hcD _ hx _ hy n hn hc hc'
    (r.order_of_mem hb hx hy (hgm.mp hs) (hgm.mp hs') hαβ hRαβ)

end TopologyByExample.Forcing.CoherentTree
