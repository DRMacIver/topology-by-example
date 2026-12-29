/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Order
public import TopologyByExample.Forcing.HechlerSplitting.Pairing
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The coding orders on the first uncountable ordinal

Use a single enumeration of the pairs of finite sets, independent of the sign
and point tables. The relation matching codes under translation also uses only
this enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

section Translation

variable {O C Y g h i k R S X Z a b c d a' b' c' d' : ZFSet.{u}}

/-- Translation by `g` on a set of entries. -/
def Move (C Y g a b : ZFSet.{u}) :=
  ∀ h ∈ C, ∀ i ∈ Y, ZFSet.pair h i ∈ a ↔ ZFSet.pair (mix h g) i ∈ b

theorem Move.symm (h : Move C Y g a b) (hc : Blocks O C) (hg : g ∈ C) : Move C Y g b a :=
  fun _ hj i hi ↦ by simpa only [mix_cancel] using (h _ (hc.add hj hg) i hi).symm

theorem Move.comp (h₁ : Move C Y g a b) (h₂ : Move C Y h b c) (hc : Blocks O C) (hg : g ∈ C) :
    Move C Y (mix g h) a c :=
  fun _ hj i hi ↦ by simpa only [mix_assoc] using
    (h₁ _ hj i hi).trans (h₂ _ (hc.add hj hg) i hi)

theorem Move.zero (C Y a : ZFSet.{u}) : Move C Y ∅ a a := by
  intro g _ i _
  rw [mix_empty]

/-- A finite set of entries: each entry is a change together with a label. -/
def Part (C Y a : ZFSet.{u}) :=
  a ⊆ ZFSet.prod C Y ∧ {x | x ∈ a}.Finite

theorem Part.union (ha : Part C Y a) (hb : Part C Y b) : Part C Y (a ∪ b) :=
  ⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (ha.1 ·) (hb.1 ·),
    (ha.2.union hb.2).subset fun _ h ↦ ZFSet.mem_union.mp h⟩

theorem Part.insert (ha : Part C Y a) (hg : g ∈ C) (hi : i ∈ Y) :
    Part C Y (insert (ZFSet.pair g i) a) := by
  refine ⟨?_, (ha.2.insert _).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩
  intro z hz
  rcases ZFSet.mem_insert_iff.mp hz with rfl | h
  exacts [ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩, ha.1 h]

theorem Part.move (ha : Part C Y a) (hc : Blocks O C) (hg : g ∈ C) :
    ∃ b, Part C Y b ∧ Move C Y g a b := by
  let b := ZFSet.pairSep (fun h i ↦ ZFSet.pair (mix h g) i ∈ a) C Y
  have hm : Move C Y g a b := by
    intro h hh i hi
    simp only [b, pair_mem_pairSep, mix_cancel, hc.add hh hg, hi, true_and]
  let f (x : ZFSet.{u}) := ZFSet.pair (mix (FSFrame.pairFst x) g) (FSFrame.pairSnd x)
  refine ⟨b, ⟨fun _ hx ↦ ?_, (ha.2.image f).subset ?_⟩, hm⟩
  · obtain ⟨h, hh, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hh, hi⟩
  intro x hx
  obtain ⟨h, -, i, -, rfl, he⟩ := ZFSet.mem_pairSep.mp hx
  exact ⟨_, he, by simp only [f, FSFrame.pairFst_pair, FSFrame.pairSnd_pair, mix_cancel]⟩

variable (hc : Blocks O C) (hg : g ∈ C) (hs : Shift C O R S g)
  (hx : MovesRows O C X Z g)

include hc hg hs

theorem Picks.move (hp : Picks O C R a h k) (hk : k ∈ ZFSet.omega)
    (hm : Move C ZFSet.omega g a a') : Picks O C S a' (mix h g) k := by
  obtain ⟨v, hv, he, ha⟩ := hp
  exact ⟨_, hc.add hv hg, (hs.iff hc hg).mp he, (hm _ hv _ hk).mp ha⟩

include hx

theorem Bans.move (hp : Bans O C R X b h k) (hk : k ∈ ZFSet.omega) (hm : Move C O g b b') :
    Bans O C S Z b' (mix h g) k := by
  obtain ⟨v, hv, he, i, hi, ha, hn, hx'⟩ := hp
  exact ⟨_, hc.add hv hg, (hs.iff hc hg).mp he, i, hi, (hm _ hv _ hi).mp ha,
    (hs _ hv _ hi).mp hn, (hx _ hv _ hi _ hk).mp hx'⟩

theorem Le.move (hl : Le O C R X a b c d) (ha : Move C ZFSet.omega g a a')
    (hb : Move C O g b b') (hc' : Move C ZFSet.omega g c c') (hd : Move C O g d d') :
    Le O C S Z a' b' c' d' := by
  intro h hh k hk
  have pos {u v : ZFSet.{u}} (hm : Move C ZFSet.omega g u v) :
      Picks O C R u (mix h g) k ↔ Picks O C S v h k := by
    refine ⟨fun hp ↦ ?_, fun hp ↦ hp.move hc hg (hs.symm hc hg) hk (hm.symm hc hg)⟩
    simpa only [mix_cancel] using hp.move hc hg hs hk hm
  have neg {u v : ZFSet.{u}} (hm : Move C O g u v) :
      Bans O C R X u (mix h g) k ↔ Bans O C S Z v h k := by
    refine ⟨fun hp ↦ ?_, fun hp ↦ hp.move hc hg (hs.symm hc hg) (hx.symm hc hg) hk
      (hm.symm hc hg)⟩
    simpa only [mix_cancel] using hp.move hc hg hs hx hk hm
  rw [← pos ha, ← neg hb, ← pos hc', ← neg hd]
  exact hl _ (hc.add hh hg) k hk

end Translation

open FSFrame Hechler

variable {O C E R S X Z W W' g h p q r i j k : ZFSet.{u}}

/-- The finite set of selections named by a condition. -/
def pos (E p : ZFSet.{u}) := pairFst (apply E p)

/-- The finite set of promises named by a condition. -/
def neg (E p : ZFSet.{u}) := pairSnd (apply E p)

/-- An enumeration of all pairs, with the empty pair at zero. -/
structure Table (O C E : ZFSet.{u}) : Prop where
  blocks : Blocks O C
  zero : ∅ ∈ O
  left : ∀ p ∈ O, Part C ZFSet.omega (pos E p)
  right : ∀ p ∈ O, Part C O (neg E p)
  all : ∀ a b, Part C ZFSet.omega a → Part C O b → ∃ p ∈ O, pos E p = a ∧ neg E p = b
  pair : ∀ p ∈ O, apply E p = ZFSet.pair (pos E p) (neg E p)
  first : pos E ∅ = ∅
  second : neg E ∅ = ∅

theorem exists_table {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ C ∈ M, ∃ E ∈ M, Table (aleph1In M) C E ∧ HasInjectionIn M C (aleph1In M) := by
  let O := aleph1In M
  have ho : O ∈ M := aleph1In_mem
  have hc : IsCardinalIn M O := isCardinalIn_aleph1In
  have hw : ZFSet.omega.{u} ⊆ O := omega_subset_aleph1In
  have h0 := hw ZFSet.omega_zero
  have hn : ZFSet.omega.{u} ∈ M := omega_mem
  have hwo := hasInjectionIn_of_subset hn hw
  have hoo := hasInjectionIn_of_subset ho (show O ⊆ O from fun _ h ↦ h)
  let C := finSubsetsIn M (ZFSet.prod O ZFSet.omega)
  have hC : C ∈ M := finSubsetsIn_mem (prod_mem ho hn)
  have hi : HasInjectionIn M C O := hasInjectionIn_finSubsetsIn (prod_mem ho hn) ho hc hw
    (hasInjectionIn_prod_of_bounds ho hc hw ho hn hoo hwo)
  have hf := prod_mem hC hn
  have hg := prod_mem hC ho
  have hs := hasInjectionIn_prod_of_bounds ho hc hw (finSubsetsIn_mem hf) (finSubsetsIn_mem hg)
    (hasInjectionIn_finSubsetsIn hf ho hc hw (hasInjectionIn_prod_of_bounds ho hc hw hC hn hi hwo))
    (hasInjectionIn_finSubsetsIn hg ho hc hw (hasInjectionIn_prod_of_bounds ho hc hw hC ho hi hoo))
  obtain ⟨E, hE, ⟨he, hall⟩, he0⟩ := exists_surjection_apply_empty ho h0
    (prod_mem (finSubsetsIn_mem hf) (finSubsetsIn_mem hg))
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn hf, empty_mem_finSubsetsIn hg⟩) hs
  refine ⟨C, hC, E, hE, ⟨blocks_fin ho isOrdinal_aleph1In, h0, ?_, ?_, ?_, ?_, ?_, ?_⟩, hi⟩
  · intro p hp
    obtain ⟨a, ha, b, _, he'⟩ := ZFSet.mem_prod.mp (apply_mem_codomain he hp)
    rw [pos, he', pairFst_pair]
    exact (mem_finSubsetsIn_iff hf).mp ha
  · intro p hp
    obtain ⟨a, _, b, hb, he'⟩ := ZFSet.mem_prod.mp (apply_mem_codomain he hp)
    rw [neg, he', pairSnd_pair]
    exact (mem_finSubsetsIn_iff hg).mp hb
  · intro a b ha hb
    obtain ⟨p, hp, h⟩ := hall _ (ZFSet.pair_mem_prod.mpr
      ⟨(mem_finSubsetsIn_iff hf).mpr ha, (mem_finSubsetsIn_iff hg).mpr hb⟩)
    exact ⟨_, hp, by rw [pos, apply_eq_of_mem (isFunction_of_isFunc he) h, pairFst_pair],
      by rw [neg, apply_eq_of_mem (isFunction_of_isFunc he) h, pairSnd_pair]⟩
  · intro p hp
    obtain ⟨a, -, b, -, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain he hp)
    rw [pos, neg, h, pairFst_pair, pairSnd_pair]
  · rw [pos, he0, pairFst_pair]
  rw [neg, he0, pairSnd_pair]

/-- Translation of codes. -/
def Match (O C E g p q : ZFSet.{u}) :=
  Move C ZFSet.omega g (pos E p) (pos E q) ∧ Move C O g (neg E p) (neg E q)

/-- The order is read using the two tables. -/
def Order (O C E R X W : ZFSet.{u}) :=
  ∀ p ∈ O, ∀ q ∈ O, ZFSet.pair p q ∈ W ↔
    Le O C R X (pos E p) (neg E p) (pos E q) (neg E q)

variable (ht : Table O C E) (hg : g ∈ C)

theorem Match.zero (O C E p : ZFSet.{u}) : Match O C E ∅ p p :=
  ⟨Move.zero _ _ _, Move.zero _ _ _⟩

include ht in
theorem Order.pre (hw : Order O C E R X W) (hs : W ⊆ ZFSet.prod O O) : IsPre O W := by
  refine ⟨hs, ht.zero, fun p hp ↦ (hw p hp p hp).mpr (Le.refl _ _ _ _ _ _),
    fun p hp ↦ (hw p hp _ ht.zero).mpr ?_, ?_⟩
  · rw [ht.first, ht.second]
    exact Le.top _ _ _ _ _ _
  intro p q r h₁ h₂
  obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hs h₁)
  have hr := (ZFSet.pair_mem_prod.mp (hs h₂)).2
  exact (hw p hp r hr).mpr (((hw _ hp _ hq).mp h₁).trans ((hw _ hq _ hr).mp h₂))

include ht hg

theorem Match.symm (e : Match O C E g p q) : Match O C E g q p :=
  ⟨e.1.symm ht.blocks hg, e.2.symm ht.blocks hg⟩

theorem Match.comp (e : Match O C E g p q) (e' : Match O C E h q r) :
    Match O C E (mix g h) p r :=
  ⟨e.1.comp e'.1 ht.blocks hg, e.2.comp e'.2 ht.blocks hg⟩

theorem Table.total (hp : p ∈ O) : ∃ q ∈ O, Match O C E g p q := by
  obtain ⟨a, ha, h₁⟩ := (ht.left p hp).move ht.blocks hg
  obtain ⟨b, hb, h₂⟩ := (ht.right p hp).move ht.blocks hg
  obtain ⟨q, hq, he, hf⟩ := ht.all a b ha hb
  exact ⟨q, hq, by rw [Match, he, hf]; exact ⟨h₁, h₂⟩⟩

theorem Order.transport (hw : Order O C E R X W) (hw' : Order O C E S Z W') (hp : IsPre O W')
    (hs : Shift C O R S g) (hx : MovesRows O C X Z g) :
    Pairing.Transport O W W' (Match O C E g) := by
  refine Pairing.Transport.of_le hp (fun _ ↦ ht.total hg)
    fun p hp q hq h r hr s hs' h' hl ↦ (hw' q hq s hs').mpr ?_
  exact ((hw p hp r hr).mp hl).move ht.blocks hg hs hx h.1 h.2 h'.1 h'.2

end TopologyByExample.Forcing.MixedTower.Orbit
