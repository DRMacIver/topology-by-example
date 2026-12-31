/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Antichains
public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.CoherentTree.Skeleton
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Names.Pools

/-!
# A Souslin tree in the extension by a coherent Souslin tree

Suppose that forcing with the coherent Souslin tree `S` over `N` adds a Souslin tree. Choosing a
node on every level gives a name for a tree order `R` on `ω₁`. Consider the pairs `(s, β)` where `s`
is a minimal node which decides the restriction of `R` to `β + 1`, and put `(s, β)` below `(s', β')`
if `s` is a restriction of `s'` and `s'` forces that `β` is below `β'`. This is a tree order in the
ground model. An uncountable chain of it, in any extension by a branch of `S`, gives a branch of `S`
and an uncountable chain of the order `R` determined by that branch. But the two branches generate
the same extension, because `S` is coherent. So there is no such chain.

If a colouring of the pairs in `N` with countably many colours had no two comparable pairs of one
colour, then the order `R` would have an uncountable antichain, so there is no such colouring.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

section Code

variable (S κ E s₀ : ZFSet.{u})

/-- The node `s` decides the order on the ordinals up to `β`. -/
@[expose] def DecidesTo (s β : ZFSet.{u}) : Prop :=
  s₀ ⊆ s ∧ β ⊆ dom s ∧ ∀ α ∈ κ, ∀ γ ∈ κ, α ⊆ β → γ ⊆ β →
    ZFSet.pair s (ZFSet.pair α γ) ∈ E ∨ ∀ t ∈ S, s ⊆ t → ZFSet.pair t (ZFSet.pair α γ) ∉ E

/-- Pairs of an ordinal and a minimal node deciding the order up to it. -/
@[expose] def specialNodes : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s ∈ S, ∃ β ∈ κ, x = ZFSet.pair s β ∧ DecidesTo S κ E s₀ s β ∧
    ∀ t ∈ S, t ⊆ s → DecidesTo S κ E s₀ t β → t = s) (ZFSet.prod S κ)

/-- The order of these pairs. -/
@[expose] def specialOrder : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ β ∈ κ, ∃ s' ∈ S, ∃ β' ∈ κ, ∃ x ∈ specialNodes S κ E s₀,
    ∃ y ∈ specialNodes S κ E s₀, z = ZFSet.pair x y ∧ x = ZFSet.pair s β ∧ y = ZFSet.pair s' β' ∧
      β ∈ β' ∧ s ⊆ s' ∧ ZFSet.pair s' (ZFSet.pair β β') ∈ E)
    (ZFSet.prod (specialNodes S κ E s₀) (specialNodes S κ E s₀))

variable {S κ E s₀} {s t s' β β' x y : ZFSet.{u}}

theorem mem_specialNodes : ZFSet.pair s β ∈ specialNodes S κ E s₀ ↔ s ∈ S ∧ β ∈ κ ∧
    DecidesTo S κ E s₀ s β ∧ ∀ t ∈ S, t ⊆ s → DecidesTo S κ E s₀ t β → t = s := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨hs, hβ, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hβ⟩, s, hs, β, hβ, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem specialNodes_cases (h : x ∈ specialNodes S κ E s₀) : ∃ s β, x = ZFSet.pair s β :=
  let ⟨_, s, _, β, _, h, _⟩ := ZFSet.mem_sep.mp h
  ⟨s, β, h⟩

/-- Membership in the specialisation order, on pairs of nodes and ordinals. -/
theorem mem_specialOrder : ZFSet.pair (ZFSet.pair s β) (ZFSet.pair s' β') ∈ specialOrder S κ E s₀ ↔
    ZFSet.pair s β ∈ specialNodes S κ E s₀ ∧ ZFSet.pair s' β' ∈ specialNodes S κ E s₀ ∧
      β ∈ β' ∧ s ⊆ s' ∧ ZFSet.pair s' (ZFSet.pair β β') ∈ E := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a, ha, b, hb, a', ha', b', hb', x, hx, y, hy, he, hx', hy',
    h⟩ ↦ ?_, fun ⟨h, h', hr⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h, h'⟩, s, (mem_specialNodes.mp h).1, β,
      (mem_specialNodes.mp h).2.1, s', (mem_specialNodes.mp h').1, β', (mem_specialNodes.mp h').2.1,
      _, h, _, h', rfl, rfl, rfl, hr⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy'
  exact ⟨hx, hy, h⟩

private theorem order_cases (h : ZFSet.pair x y ∈ specialOrder S κ E s₀) :
    ∃ s β s' β', x = ZFSet.pair s β ∧ y = ZFSet.pair s' β' := by
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
  obtain ⟨s, β, h⟩ := specialNodes_cases hx
  obtain ⟨s', β', h'⟩ := specialNodes_cases hy
  exact ⟨s, β, s', β', h, h'⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem triple_def (hE : E ∈ M) (i j k : ℕ) :
    DefinablePred M (fun ρ ↦ ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ E) := by
  refine (DefinablePred.bex_const trans (ran_mem hE)
    ((Delta0Pred.isPair trans nonempty (j + 1) (k + 1) 0).toDefinable.and
      (Delta0Pred.pair_mem_const trans nonempty hE (i + 1) 0).toDefinable)).of_iff fun ρ _ ↦
        ⟨fun ⟨z, _, hz, h⟩ ↦ ?_, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  exact (show z = ZFSet.pair (ρ j) (ρ k) from hz) ▸ h

private theorem dec_def (hS : S ∈ M) (hκ : κ ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    Definable2 M (DecidesTo S κ E s₀) := by
  have hsub : DefinablePred M (fun ρ ↦ s₀ ⊆ ρ 0) :=
    ((PureDelta0.subset 1 0).toDefinable1 (M := M) [s₀] (by simp [hs₀])).of_iff fun _ _ ↦ Iff.rfl
  exact (hsub.and ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).toDefinablePred.and
    (DefinablePred.ball_const trans hκ (DefinablePred.ball_const trans hκ
      ((PureDelta0.subset 1 3).toDefinablePred.imp ((PureDelta0.subset 0 3).toDefinablePred.imp
        ((triple_def hE 2 1 0).or (DefinablePred.ball_const trans hS
          ((PureDelta0.subset 3 0).toDefinablePred.imp (triple_def hE 0 2 1).not))))))))).of_iff
            fun _ _ ↦ Iff.rfl

private theorem nodes_mem (hS : S ∈ M) (hκ : κ ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    specialNodes S κ E s₀ ∈ M := by
  have hd := dec_def hS hκ hE hs₀
  exact sep_mem_of_definable ((DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
    ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
      ((hd.reindex (fun | 0 => 1 | _ => 0)).and (DefinablePred.ball_const trans hS
        ((PureDelta0.subset 0 2).toDefinablePred.imp ((hd.reindex (fun | 0 => 0 | _ => 1)).imp
          (PureDelta0.eq 0 2).toDefinablePred))))))).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hS hκ)

private theorem order_mem (hS : S ∈ M) (hκ : κ ∈ M) (hE : E ∈ M) (hs₀ : s₀ ∈ M) :
    specialOrder S κ E s₀ ∈ M := by
  have hX := nodes_mem hS hκ hE hs₀
  exact sep_mem_of_definable ((DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
    (DefinablePred.bex_const trans hS (DefinablePred.bex_const trans hκ
      (DefinablePred.bex_const trans hX (DefinablePred.bex_const trans hX
        ((Delta0Pred.isPair trans nonempty 1 0 6).toDefinable.and
          ((Delta0Pred.isPair trans nonempty 5 4 1).toDefinable.and
            ((Delta0Pred.isPair trans nonempty 3 2 0).toDefinable.and
              ((DefinablePred.mem nonempty 4 2).and ((PureDelta0.subset 5 3).toDefinablePred.and
                (triple_def hE 3 4 2)))))))))))).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hX hX)

end Code

/-- A relation in the ground model which determines a tree order on `ω₁` from each branch through
the node `s₀`. -/
structure Reading (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (E s₀ : ZFSet.{u}) (R : Set ZFSet.{u} → ZFSet.{u}) :
    Prop where
  mem : E ∈ N.carrier
  node : s₀ ∈ S
  mono : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ z, ZFSet.pair s z ∈ E → ZFSet.pair t z ∈ E
  val_mem : ∀ b (hb : IsGeneric (souslinTreePoset S hS hT) b), R b ∈ (N.extend _ hb).carrier
  read : ∀ b, IsGeneric (souslinTreePoset S hS hT) b → ∀ α ∈ aleph1In N.carrier,
    ∀ β ∈ aleph1In N.carrier,
      (ZFSet.pair α β ∈ R b ↔ ∃ s ∈ b, ZFSet.pair s (ZFSet.pair α β) ∈ E)
  tree : ∀ b (hb : IsGeneric (souslinTreePoset S hS hT) b), s₀ ∈ b →
    IndexTree (N.extend _ hb).carrier (aleph1In N.carrier) (R b)

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

theorem exists_reading_of_isGeneric (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ E s₀ R, Reading N hS hT E s₀ R ∧ s₀ ∈ b ∧ ∀ A ∈ (N.extend _ hb).carrier,
      A ⊆ aleph1In N.carrier → ¬ IsCountableIn (N.extend _ hb).carrier A →
        ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R b := by
  let P := souslinTreePoset S hS hT
  let κ := aleph1In N.carrier
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hκκ := prod_mem hκ hκ
  have h1 (b) (hb : IsGeneric P b) : aleph1In (N.extend _ hb).carrier = κ :=
    ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  obtain ⟨T, hTm, hTs⟩ := hsou
  obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, htree, hanti⟩ := exists_indexTree hTm hTs
  rw [h1 b hb] at htree hanti
  let ρ : ℕ → ZFSet.{u} := fun | 0 => σ | 1 => check P.one κ | _ => check P.one ZFSet.omega
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨s₀, hs₀, hf⟩ := (IndexTree.pureFormula 1 0 2).exists_forcing N P hb (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hσ, check_mem P.one_mem hκ, check_mem P.one_mem hw])
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hσn, isName_check P.one_mem_P _, isName_check P.one_mem_P _])
    (fun _ ↦ by
      change IndexTree _ (val b (check P.one κ)) (val b σ)
      rwa [val_check hb.one_mem])
  let R (p z : ZFSet.{u}) := z ∈ ZFSet.prod κ κ ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 N.carrier R := (((definable3_forcesMem_check N P hκκ).reindex
    (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE (p z) : ZFSet.pair p z ∈ ZFSet.pairSep R S (ZFSet.prod κ κ) ↔
      p ∈ S ∧ z ∈ ZFSet.prod κ κ ∧ ForcesMem P p (check P.one z) σ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h.2⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, hb, h⟩⟩
  refine ⟨_, s₀, fun b ↦ val b σ, ⟨pairSep_mem hR hS hκκ, hb.subset hs₀, fun s hs t ht h z hz ↦ ?_,
    fun b hb ↦ ⟨σ, hσ, hσn, rfl⟩, fun b hb α hα β hβ ↦ ?_, fun b hb h ↦ ?_⟩, hs₀, hanti⟩
  · obtain ⟨-, hz, h'⟩ := (hE s z).mp hz
    exact (hE t z).mpr ⟨ht, hz, h'.mono ((souslinTreePoset_le_iff hS hT).mpr ⟨ht, hs, h⟩)⟩
  · have hz := ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩
    have h := truth_mem hb (check_mem P.one_mem (N.model.trans hκκ hz)) hσ
      (isName_check P.one_mem_P _) hσn
    rw [val_check hb.one_mem] at h
    exact h.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hE p _).mpr ⟨hb.subset hp, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hE p _).mp h).2.2⟩⟩
  have := hf b hb h (val_check hb.one_mem _)
  change IndexTree _ (val b (check P.one κ)) (val b σ) at this
  rwa [val_check hb.one_mem] at this

namespace Reading

variable {E s₀ : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}} (r : Reading N hS hT E s₀ R)
include r

/-- The nodes of the auxiliary order. -/
abbrev X (_ : Reading N hS hT E s₀ R) := specialNodes S (aleph1In N.carrier) E s₀

/-- The auxiliary order. -/
abbrev D (_ : Reading N hS hT E s₀ R) := specialOrder S (aleph1In N.carrier) E s₀

variable {s t s' β β' α γ : ZFSet.{u}}

local notation "Decides" => DecidesTo S (aleph1In N.carrier) E s₀

private theorem dec_mono (hs : s ∈ S) (ht : t ∈ S) (h : s ⊆ t) (hβ : β' ⊆ β)
    (hd : Decides s β) : Decides t β' := by
  obtain ⟨h₀, h₁, h₂⟩ := hd
  refine ⟨fun _ hx ↦ h (h₀ hx), fun ξ hξ ↦ ?_, fun α hα γ hγ hαβ hγβ ↦ ?_⟩
  · obtain ⟨c, hc⟩ := mem_dom.mp (h₁ (hβ hξ))
    exact mem_dom.mpr ⟨c, h hc⟩
  refine (h₂ α hα γ hγ (fun _ h ↦ hβ (hαβ h)) fun _ h ↦ hβ (hγβ h)).imp (r.mono s hs t ht h _)
    fun h' w hw htw ↦ h' w hw fun _ hx ↦ htw (h hx)

private theorem dec_read (hb : IsGeneric (souslinTreePoset S hS hT) b) (hs : s ∈ b)
    (hd : Decides s β) (hα : α ∈ aleph1In N.carrier) (hγ : γ ∈ aleph1In N.carrier)
    (hαβ : α ⊆ β) (hγβ : γ ⊆ β) :
    ZFSet.pair α γ ∈ R b ↔ ZFSet.pair s (ZFSet.pair α γ) ∈ E := by
  rw [r.read b hb α hα γ hγ]
  refine ⟨fun ⟨t, ht, h⟩ ↦ (hd.2.2 α hα γ hγ hαβ hγβ).resolve_right fun hn ↦ ?_, fun h ↦ ⟨s, hs, h⟩⟩
  rcases (isBranch_of_isGeneric hS hT hb).chain s hs t ht with h' | h'
  · exact hn t (hb.subset ht) h' h
  exact hn s (hb.subset hs) (fun _ h ↦ h) (r.mono t (hb.subset ht) s (hb.subset hs) h' _ h)

omit r in
theorem ord (hβ : β ∈ aleph1In N.carrier) : ZFSet.IsOrdinal β := isOrdinal_aleph1In.mem hβ

/-- Minimal deciding nodes increase with the ordinal. -/
theorem sub_of_le (hs : ZFSet.pair s β ∈ r.X) (hs' : s' ∈ S) (hd : Decides s' β')
    (hβ : β ⊆ β') (h : s ⊆ s' ∨ s' ⊆ s) : s ⊆ s' := by
  rcases h with h | h
  · exact h
  rw [(mem_specialNodes.mp hs).2.2.2 s' hs' h (r.dec_mono hs' hs' (fun _ h ↦ h) hβ hd)]

theorem order_iff (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hs : ZFSet.pair s β ∈ r.X) (hs' : ZFSet.pair s' β' ∈ r.X) (hsb : s ∈ b) (hsb' : s' ∈ b) :
    ZFSet.pair (ZFSet.pair s β) (ZFSet.pair s' β') ∈ r.D ↔ ZFSet.pair β β' ∈ R b := by
  obtain ⟨-, hβ, hd, -⟩ := mem_specialNodes.mp hs
  obtain ⟨hsS', hβ', hd', -⟩ := mem_specialNodes.mp hs'
  have hr (h : β ∈ β') := r.dec_read hb hsb' hd' hβ hβ' ((ord hβ').isTransitive _ h) fun _ h ↦ h
  refine mem_specialOrder.trans ⟨fun ⟨_, _, h, _, h'⟩ ↦ (hr h).mpr h', fun h ↦ ?_⟩
  obtain ⟨a, -, c, -, he, hac⟩ := (r.tree b hb ((isBranch_of_isGeneric hS hT hb).down s hsb _
    r.node hd.1)).lt _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hs, hs', hac, r.sub_of_le hs hsS' hd' ((ord hβ').isTransitive _ hac)
    ((isBranch_of_isGeneric hS hT hb).chain s hsb s' hsb'), (hr hac).mp h⟩

omit r in
/-- A generic filter through a given node. -/
private theorem exists_filter (hs : s ∈ S) :
    ∃ b, IsGeneric (souslinTreePoset S hS hT) b ∧ ∀ t ∈ S, t ⊆ s → t ∈ b := by
  obtain ⟨b, hb, hsb⟩ := exists_generic N (souslinTreePoset S hS hT) hs
  exact ⟨b, hb, fun t ht h ↦ (isBranch_of_isGeneric hS hT hb).down s hsb t ht h⟩

private theorem order_trans (x y z : ZFSet.{u}) (hxy : ZFSet.pair x y ∈ r.D)
    (hyz : ZFSet.pair y z ∈ r.D) : ZFSet.pair x z ∈ r.D := by
  obtain ⟨s, β, s', β', rfl, rfl⟩ := order_cases hxy
  obtain ⟨_, _, t, γ, he, rfl⟩ := order_cases hyz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hs, hs', -, h, -⟩ := mem_specialOrder.mp hxy
  obtain ⟨-, ht, -, h', -⟩ := mem_specialOrder.mp hyz
  obtain ⟨hsS, hβ, hd, -⟩ := mem_specialNodes.mp hs
  obtain ⟨hsS', hβ', -⟩ := mem_specialNodes.mp hs'
  obtain ⟨htS, hγ, -⟩ := mem_specialNodes.mp ht
  obtain ⟨b, hb, hbt⟩ := exists_filter (hS := hS) (hT := hT) htS
  have hsb := hbt s hsS fun _ hx ↦ h' (h hx)
  have hsb' := hbt s' hsS' h'
  have htb := hbt t htS fun _ h ↦ h
  exact (r.order_iff hb hs ht hsb htb).mpr ((r.tree b hb (hbt _ r.node fun _ hx ↦
    h' (h (hd.1 hx)))).trans β hβ β' hβ' γ hγ ((r.order_iff hb hs hs' hsb hsb').mp hxy)
      ((r.order_iff hb hs' ht hsb' htb).mp hyz))

private theorem order_tree (x y z : ZFSet.{u}) (hxz : ZFSet.pair x z ∈ r.D)
    (hyz : ZFSet.pair y z ∈ r.D) :
    x = y ∨ ZFSet.pair x y ∈ r.D ∨ ZFSet.pair y x ∈ r.D := by
  obtain ⟨s, β, t, γ, rfl, rfl⟩ := order_cases hxz
  obtain ⟨s', β', _, _, rfl, he⟩ := order_cases hyz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hs, ht, -, h, -⟩ := mem_specialOrder.mp hxz
  obtain ⟨hs', -, -, h', -⟩ := mem_specialOrder.mp hyz
  obtain ⟨hsS, hβ, hd, -⟩ := mem_specialNodes.mp hs
  obtain ⟨hsS', hβ', hd', -⟩ := mem_specialNodes.mp hs'
  obtain ⟨htS, hγ, -⟩ := mem_specialNodes.mp ht
  obtain ⟨b, hb, hbt⟩ := exists_filter (hS := hS) (hT := hT) htS
  have hsb := hbt s hsS h
  have hsb' := hbt s' hsS' h'
  have htb := hbt t htS fun _ h ↦ h
  rcases (r.tree b hb (hbt _ r.node fun _ hx ↦ h (hd.1 hx))).tree β hβ β' hβ' γ hγ
    ((r.order_iff hb hs ht hsb htb).mp hxz) ((r.order_iff hb hs' ht hsb' htb).mp hyz) with
      rfl | h | h
  · have hc := (isBranch_of_isGeneric hS hT hb).chain s hsb s' hsb'
    have h₁ := r.sub_of_le hs hsS' hd' (fun _ h ↦ h) hc
    have h₂ := r.sub_of_le hs' hsS hd (fun _ h ↦ h) hc.symm
    exact .inl (by rw [ZFSet.ext fun z ↦ ⟨fun h ↦ h₁ h, fun h ↦ h₂ h⟩])
  · exact .inr (.inl ((r.order_iff hb hs hs' hsb hsb').mpr h))
  exact .inr (.inr ((r.order_iff hb hs' hs hsb' hsb).mpr h))

theorem X_mem : r.X ∈ N.carrier :=
  nodes_mem hS aleph1In_mem r.mem (N.model.trans hS r.node)

theorem D_mem : r.D ∈ N.carrier :=
  order_mem hS aleph1In_mem r.mem (N.model.trans hS r.node)

/-- The auxiliary order has no uncountable chain in any extension by a branch. -/
private theorem chain_countable (hc : Coherent S)
    (hb : IsGeneric (souslinTreePoset S hS hT) b) {C : ZFSet.{u}}
    (hC : C ∈ (N.extend _ hb).carrier) (hCX : C ⊆ r.X)
    (hch : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → ZFSet.pair x y ∈ r.D ∨ ZFSet.pair y x ∈ r.D) :
    IsCountableIn (N.extend _ hb).carrier C := by
  let K := (N.extend _ hb).carrier
  let κ := aleph1In N.carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  have hκ : κ ∈ K := hNK aleph1In_mem
  have hSK : S ∈ K := hNK hS
  let C' := ZFSet.sep (fun β ↦ ∃ s ∈ S, ∃ x ∈ C, x = ZFSet.pair s β) κ
  have hC' : C' ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hSK
    (DefinablePred.bex_const trans hC (Delta0Pred.isPair trans nonempty 1 2 0).toDefinable)).of_iff
      fun _ _ ↦ Iff.rfl) hκ
  have hlt {s β s' β'} (h : ZFSet.pair s β ∈ C) (h' : ZFSet.pair s' β' ∈ C) (hβ : β ∈ β') :
      ZFSet.pair (ZFSet.pair s β) (ZFSet.pair s' β') ∈ r.D := by
    rcases hch _ h _ h' fun he ↦ ZFSet.mem_irrefl β' (by
      rw [(ZFSet.pair_inj.mp he).2] at hβ; exact hβ) with h'' | h''
    · exact h''
    exact (ZFSet.mem_asymm hβ (mem_specialOrder.mp h'').2.2.1).elim
  have hinj : IsCountableIn K C' → IsCountableIn K C := fun h ↦ by
    refine SouslinPair.countable_of_relation hC hC' h
      (R := fun x β ↦ ∃ s ∈ S, x = ZFSet.pair s β) ((DefinablePred.bex_const trans hSK
        (Delta0Pred.isPair trans nonempty 0 2 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
          (fun x hx ↦ ?_) ?_
    · obtain ⟨s, β, rfl⟩ := specialNodes_cases (hCX hx)
      obtain ⟨hs, hβ, -⟩ := mem_specialNodes.mp (hCX hx)
      exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, s, hs, _, hx, rfl⟩, s, hs, rfl⟩
    rintro _ hx _ hy β - ⟨s, -, rfl⟩ ⟨s', -, rfl⟩
    by_contra hne
    exact (hch _ hx _ hy hne).elim (fun h ↦ ZFSet.mem_irrefl _ (mem_specialOrder.mp h).2.2.1)
      fun h ↦ ZFSet.mem_irrefl _ (mem_specialOrder.mp h).2.2.1
  by_contra hu
  have hu' : ¬ IsCountableIn K C' := fun h ↦ hu (hinj h)
  have hcof (α) (hα : α ∈ κ) : ∃ s β, ZFSet.pair s β ∈ C ∧ α ∈ β := by
    obtain ⟨β, hβ, hαβ⟩ := unbounded_of_uncountable_aleph1 hC' (h1.symm ▸ ZFSet.sep_subset) hu' α
      (h1.symm ▸ hα)
    obtain ⟨-, s, -, _, h, rfl⟩ := ZFSet.mem_sep.mp hβ
    exact ⟨s, β, h, hαβ⟩
  let B := ZFSet.sep (fun t ↦ ∃ s ∈ S, ∃ β ∈ κ, ZFSet.pair s β ∈ C ∧ t ⊆ s) S
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hSK
    (DefinablePred.bex_const trans hκ ((Delta0Pred.pair_mem_const trans nonempty hC 1 0).toDefinable
      |>.and (PureDelta0.subset 2 1).toDefinablePred))).of_iff fun _ _ ↦ Iff.rfl) hSK
  have hCs {s β} (h : ZFSet.pair s β ∈ C) : s ∈ S ∧ β ∈ κ ∧ Decides s β :=
    let ⟨a, b, c, _⟩ := mem_specialNodes.mp (hCX h)
    ⟨a, b, c⟩
  have hcmp {s β s' β'} (h : ZFSet.pair s β ∈ C) (h' : ZFSet.pair s' β' ∈ C) :
      s ⊆ s' ∨ s' ⊆ s := by
    by_cases he : ZFSet.pair s β = ZFSet.pair s' β'
    · exact .inl ((ZFSet.pair_inj.mp he).1 ▸ fun _ h ↦ h)
    exact (hch _ h _ h' he).imp (fun h ↦ (mem_specialOrder.mp h).2.2.2.1)
      fun h ↦ (mem_specialOrder.mp h).2.2.2.1
  have hbelow {t t' s} (ht : t ∈ S) (ht' : t' ∈ S) (hs : s ∈ S) (h : t ⊆ s) (h' : t' ⊆ s) :
      t ⊆ t' ∨ t' ⊆ t := by
    obtain ⟨b, hb, hbt⟩ := exists_filter (hS := hS) (hT := hT) hs
    exact (isBranch_of_isGeneric hS hT hb).chain t (hbt t ht h) t' (hbt t' ht' h')
  have hbr : IsBranch N.carrier S {t | t ∈ B} := by
    refine ⟨fun s hs ↦ (ZFSet.mem_sep.mp hs).1, fun t ht t' ht' ↦ ?_, fun t ht t' ht' h ↦ ?_,
      fun α hα ↦ ?_⟩
    · obtain ⟨ht, s, hs, β, -, h, hts⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨ht', s', hs', β', -, h', hts'⟩ := ZFSet.mem_sep.mp ht'
      rcases hcmp h h' with hc | hc
      · exact hbelow ht ht' hs' (fun _ hx ↦ hc (hts hx)) hts'
      exact hbelow ht ht' hs hts fun _ hx ↦ hc (hts' hx)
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
  obtain ⟨f, hf, hfi⟩ := (r.tree _ hg (hbr.down s (hin h) _ r.node (hCs h).2.2.1)).chain C'
    (hsub hC') (fun α hα ↦ (ZFSet.mem_sep.mp hα).1) fun α hα β hβ hαβ ↦ by
      obtain ⟨-, s, -, _, h, rfl⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨-, s', -, _, h', rfl⟩ := ZFSet.mem_sep.mp hβ
      exact (r.order_iff hg (hCX h) (hCX h') (hin h) (hin h')).mp (hlt h h' hαβ)
  exact hu' ⟨f, hsub' hf, hfi⟩

/-- The auxiliary order is thin in every extension by a branch. -/
theorem thin (hc : Coherent S) (hb : IsGeneric (souslinTreePoset S hS hT) b) :
    ThinOrder (N.extend _ hb).carrier r.X r.D := by
  let K := (N.extend _ hb).carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  refine ⟨fun x hx ↦ ?_, r.order_trans, r.order_tree, fun y hy ↦ ?_, fun C hC hCX h ↦
    r.chain_countable hc hb hC hCX h⟩
  · obtain ⟨s, β, _, _, rfl, -⟩ := order_cases hx
    exact ZFSet.mem_irrefl _ (mem_specialOrder.mp hx).2.2.1
  obtain ⟨t, γ, rfl⟩ := specialNodes_cases hy
  obtain ⟨ht, hγ, -⟩ := mem_specialNodes.mp hy
  have hyN := N.model.trans r.X_mem hy
  have hγN := N.model.trans aleph1In_mem hγ
  have hP : ZFSet.sep (fun x ↦ ZFSet.pair x (ZFSet.pair t γ) ∈ r.D) r.X ∈ N.carrier :=
    sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N.carrier)
      [ZFSet.pair t γ, r.D] (by simp [hyN, r.D_mem])).of_iff fun _ _ ↦ Iff.rfl) r.X_mem
  obtain ⟨f, hf, hfi⟩ : IsCountableIn N.carrier
      (ZFSet.sep (fun x ↦ ZFSet.pair x (ZFSet.pair t γ) ∈ r.D) r.X) := by
    refine SouslinPair.countable_of_relation hP hγN (isCountableIn_of_mem_aleph1In hγ)
      (R := fun x β ↦ ∃ s ∈ S, x = ZFSet.pair s β) ((DefinablePred.bex_const trans hS
        (Delta0Pred.isPair trans nonempty 0 2 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
          (fun x hx ↦ ?_) ?_
    · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨s, β, rfl⟩ := specialNodes_cases hx
      exact ⟨β, (mem_specialOrder.mp h).2.2.1, s, (mem_specialNodes.mp hx).1, rfl⟩
    rintro _ hx _ hx' β - ⟨s, -, rfl⟩ ⟨s', -, rfl⟩
    rcases r.order_tree _ _ _ (ZFSet.mem_sep.mp hx).2 (ZFSet.mem_sep.mp hx').2 with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (mem_specialOrder.mp h).2.2.1).elim
    exact (ZFSet.mem_irrefl _ (mem_specialOrder.mp h).2.2.1).elim
  exact ⟨f, hNK hf, hfi⟩

/-- Every branch contains a minimal node deciding the order up to a given ordinal. -/
theorem exists_node (hb : IsGeneric (souslinTreePoset S hS hT) b) (h₀ : s₀ ∈ b)
    (hβ : β ∈ aleph1In N.carrier) : ∃ s ∈ b, ZFSet.pair s β ∈ r.X := by
  let κ := aleph1In N.carrier
  have ho : ZFSet.IsOrdinal κ := isOrdinal_aleph1In
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  have hβN := N.model.trans aleph1In_mem hβ
  have hs₀ := N.model.trans hS r.node
  obtain ⟨s, hs, hd, -⟩ := hb.meets_definable_denseBelow h₀ (Q := fun s ↦ Decides s β)
    (((dec_def hS aleph1In_mem r.mem hs₀).reindex (fun | 0 => 1 | _ => 0)).spec hβN |>.of_iff
      fun _ _ ↦ Iff.rfl) fun q hq hq₀ ↦ by
      have hE := r.mem
      obtain ⟨q', hq', hqd, hqq⟩ := hT.2.2.2.2.1 q hq (β ∪ dom q)
        (union_mem_of_isOrdinal ho hβ (hT.isOrdinal_dom hq)) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      have hIc := isCountableIn_insert hβN hβN (isCountableIn_of_mem_aleph1In hβ)
      have hI := insert_mem hβN hβN
      obtain ⟨s, hs, hqs, h⟩ := hT.exists_settling hS (prod_mem hI hI)
        (isCountableIn_prod hI hI hIc hIc) (P := fun z s ↦ ZFSet.pair s z ∈ E)
        ((Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        (fun z _ y hy w hw hyw ↦ r.mono y hy w hw hyw z) hq'
      refine ⟨s, hs, hle.mpr ⟨hs, hq, fun _ h ↦ hqs (hqq h)⟩, fun _ h ↦
        hqs (hqq ((hle.mp hq₀).2.2 h)), fun ξ hξ ↦ ?_, fun α hα γ hγ hαβ hγβ ↦ ?_⟩
      · obtain ⟨c, hc⟩ := mem_dom.mp (hqd.symm ▸ ZFSet.mem_union.mpr (.inl hξ) : ξ ∈ dom q')
        exact mem_dom.mpr ⟨c, hqs hc⟩
      have hin {α} (hα : α ∈ κ) (h : α ⊆ β) : α ∈ insert β β := by
        rcases (ord hα).mem_trichotomous (ord hβ) with h' | h' | h'
        · exact ZFSet.mem_insert_of_mem _ h'
        · exact h' ▸ ZFSet.mem_insert _ _
        exact (ZFSet.mem_irrefl _ (h h')).elim
      exact h _ (ZFSet.pair_mem_prod.mpr ⟨hin hα hαβ, hin hγ hγβ⟩)
  -- take such a node of least length
  obtain ⟨m, ⟨hm, hmd⟩, hmin⟩ := (InvImage.wf (fun s : ZFSet.{u} ↦ dom s)
    ZFSet.mem_wf).has_min {s | s ∈ b ∧ Decides s β} ⟨s, hs, hd⟩
  refine ⟨m, hm, mem_specialNodes.mpr ⟨hb.subset hm, hβ, hmd, fun t ht h htd ↦ ?_⟩⟩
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

end Reading

/-- **A Souslin tree in the extension by a coherent Souslin tree** gives a tree order in the ground
model which is thin in every extension of this kind, and for which every ground model colouring with
countably many colours has two comparable elements of one colour. -/
theorem exists_thinOrder (hc : Coherent S) (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ X ∈ N.carrier, ∃ D ∈ N.carrier, HasInjectionIn N.carrier X (aleph1In N.carrier) ∧
      (∀ b (hb : IsGeneric (souslinTreePoset S hS hT) b),
        ThinOrder (N.extend _ hb).carrier X D) ∧
      ∀ c ∈ N.carrier, (∀ x ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ c) →
        ∃ x ∈ X, ∃ y ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ c ∧ ZFSet.pair y n ∈ c ∧
          ZFSet.pair x y ∈ D := by
  obtain ⟨E, s₀, R, r, h₀, hanti⟩ := exists_reading_of_isGeneric hb hsou
  refine ⟨r.X, r.X_mem, r.D, r.D_mem, ?_, fun b hb ↦ r.thin hc hb, fun c hcN hcX ↦ ?_⟩
  · have h1 := aleph1In_mem (M := N.carrier)
    exact hasInjectionIn_trans r.X_mem (prod_mem h1 h1) h1 (hasInjectionIn_trans r.X_mem
      (prod_mem hS h1) (prod_mem h1 h1) (hasInjectionIn_of_subset r.X_mem ZFSet.sep_subset)
        (hasInjectionIn_prod_map hS h1 h1 h1 (souslinTree_empty_and_inj hS hT).2
          (hasInjectionIn_of_subset h1 fun _ h ↦ h)))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let K := (N.extend _ hb).carrier
  let κ := aleph1In N.carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  have hκ : κ ∈ K := hNK aleph1In_mem
  have hg : genericSet (souslinTreePoset S hS hT) b ∈ K :=
    genericSet_mem_genericExtension _ hb.toIsFilter
  have hgm {z} : z ∈ genericSet (souslinTreePoset S hS hT) b ↔ z ∈ b := mem_genericSet hb.subset
  have hXK := hNK r.X_mem
  have hR : Definable2 K (fun β n ↦ ∃ s ∈ genericSet (souslinTreePoset S hS hT) b, ∃ x ∈ r.X,
      x = ZFSet.pair s β ∧ ZFSet.pair x n ∈ c) :=
    (DefinablePred.bex_const trans hg (DefinablePred.bex_const trans hXK
      ((Delta0Pred.isPair trans nonempty 1 2 0).toDefinable.and
        (Delta0Pred.pair_mem_const trans nonempty (hNK hcN) 0 3).toDefinable))).of_iff
          fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hu⟩ := exists_uncountable_class hκ omega_mem isCountableIn_omega
    (h1 ▸ not_isCountableIn_aleph1In (M := K)) hR fun β hβ ↦ by
      obtain ⟨s, hs, h⟩ := r.exists_node hb h₀ hβ
      obtain ⟨n, hn, hc⟩ := hcX _ h
      exact ⟨n, hn, s, hgm.mpr hs, _, h, rfl, hc⟩
  obtain ⟨α, hα, β, hβ, hαβ⟩ := hanti _ (sep_mem_of_definable
    (((hR.reindex (fun | 0 => 1 | _ => 0)).spec (trans omega_mem hn)).of_iff fun _ _ ↦ Iff.rfl) hκ)
      ZFSet.sep_subset hu
  obtain ⟨-, s, hs, _, hx, rfl, hc⟩ := ZFSet.mem_sep.mp hα
  obtain ⟨-, s', hs', _, hy, rfl, hc'⟩ := ZFSet.mem_sep.mp hβ
  exact ⟨_, hx, _, hy, n, hn, hc, hc', (r.order_iff hb hx hy (hgm.mp hs) (hgm.mp hs')).mpr hαβ⟩

end TopologyByExample.Forcing.CoherentTree
