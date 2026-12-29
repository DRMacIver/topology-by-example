/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.Orbit.Action
public import TopologyByExample.Forcing.OrbitTower.Translation

/-!
# Changing the branch in a tower comparison

A normal condition uses one set of promises, restricted to the levels below
each coordinate. Translating this set once gives a witness to normality after
the change of branch. Thus the permutations read from the moved filter do
not change, and the renamed promises are evaluated against the same sets of
integers as before.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel MixedTower

variable {D : MixedTower.Code.{u}} {A C g p L ζ : ZFSet.{u}}
  {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

section Normal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A single translation of the promises witnesses normality at every coordinate. -/
theorem Stable.normal (s : Stable V D A u) (hs : Shifts V A C u)
    (hg : g ∈ finSubsetsIn V (aleph1In V)) (hp : p ∈ fsDomain V (aleph2In V))
    {n : ℕ} (hn : NormalAt D n L p) :
    NormalAt D n (translate (apply A g) L) (apply (apply A g) p) := by
  have hd := hs.support g hg p hp
  have label (δ) (hδ : δ ∈ dom p) : apply p δ ∈ aleph1In V := by
    have h := (mem_fsDomain aleph2In_mem).mp hp
    exact (ZFSet.pair_mem_prod.mp (h.2.1 (pair_apply_mem h.2.2.1 hδ))).2
  refine ⟨s.sets g hg _ hn.mem, ?_, ?_, ?_, ?_⟩
  · intro δ ν hx
    obtain ⟨δ', μ, hm, he⟩ := mem_translate.mp hx
    rw [hd, (ZFSet.pair_inj.mp he).1]
    exact hn.level δ' μ hm
  · intro δ hδ ht
    rw [hd] at hδ
    rw [hs.value g hg p hp δ hδ, s.stem δ ht g hg _ (label δ hδ)]
    exact hn.stem δ hδ ht
  · intro δ hδ ht
    rw [hd] at hδ
    rw [hs.value g hg p hp δ hδ, s.prom δ ht g hg _ (label δ hδ),
      hn.prom δ hδ ht, translate_low]
  · simpa only [hd] using hn.prev

private theorem empty_iff (ok : D.Ok V) (hL : L ∈ D.X) (f : ZFSet.{u}) :
    translate f L = ∅ ↔ L = ∅ := by
  refine ⟨fun h ↦ (ZFSet.eq_empty _).mpr fun x hx ↦ ?_, ?_⟩
  · obtain ⟨δ, _, ν, rfl, _⟩ := ok.name L hL x hx
    exact ZFSet.notMem_empty _ (h ▸ mem_translate.mpr ⟨δ, ν, hx, rfl⟩)
  · rintro rfl
    exact translate_empty f

private theorem eval {P : ForcingPoset V} {G : Set ZFSet.{u}} {ν : ZFSet.{u}}
    (h : Orbit.Action P (aleph1In V) A) (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hν : ∀ i t, ZFSet.pair i t ∈ ν → t ∈ P.P) :
    Tower.ev (Orbit.move P A g G) (rename (apply A g) ν) = Tower.ev G ν := by
  refine Set.ext fun i ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hp, hx⟩
    obtain ⟨j, t, ht, he⟩ := mem_rename.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨t, (h.back hg (hν _ _ ht)).mp hp, ht⟩
  · rintro ⟨t, ht, hx⟩
    exact ⟨_, (h.back hg (hν _ _ hx)).mpr ht, mem_rename.mpr ⟨_, t, hx, rfl⟩⟩

end Normal

namespace Stable

variable {M : CTM.{u}} {B : Book M} {β a b : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "V" => M.carrier
local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W
local notation "κ" => aleph2In V

local notation "P(" h ")" => B.poset (B.index_lt h)

/-- The moved filter reads the same permutation at a tower stage. -/
theorem permutation (s : Stable V D A u) (hs : Shifts V A C u)
    (hβ : β ∈ κ) (h : Orbit.Action P(hβ) W A) (hg : g ∈ Γ) (hG : IsGeneric P(hβ) G)
    (hζ : ζ ∈ D.T) : tow D (Orbit.move P(hβ) A g G) ζ = tow D G ζ := by
  funext i j
  have step {H K : Set ZFSet.{u}}
      (ht : ∀ q ∈ H, q ∈ (B.poset (B.index_lt hβ)).P ∧ apply (apply A g) q ∈ K) :
      tow D H ζ i j → tow D K ζ i j := by
    rintro ⟨q, hq, ⟨n, L, hn⟩, hd, hij⟩
    obtain ⟨hp, hm⟩ := ht q hq
    have hi := B.index_lt hβ
    have hq' := fsDomain_mono (B.index_mem hi) aleph2In_mem (B.index_subset hi) hp
    refine ⟨_, hm, ⟨n, _, s.normal hs hg hq' hn⟩, ?_, ?_⟩
    · rwa [hs.support g hg _ hq']
    rw [hs.value g hg _ hq' _ hd, s.stem _ hζ g hg _ (Book.dom_apply hi hp hd).1]
    exact hij
  exact propext ⟨step fun _ hp ↦ hp,
    step fun _ hp ↦ ⟨hG.subset hp, (h.back hg (hG.subset hp)).mpr hp⟩⟩

private theorem follows (s : Stable V D A u) (hs : Shifts V A C u)
    (ok : D.Ok V) (hβ : β ∈ κ) (hb : β ∈ D.T)
    (h : Orbit.Action P(hβ) W A) (hg : g ∈ Γ) (hG : IsGeneric P(hβ) G)
    (hL : L ∈ D.X) (hl : Tower.low L β = L)
    {k : ℕ} {f : ℕ → ℕ → Prop} :
    (∀ δ ν, ZFSet.pair δ ν ∈ translate (apply A g) L →
      Tower.Follows k f (tow D (Orbit.move P(hβ) A g G) δ)
        (Tower.ev (Orbit.move P(hβ) A g G) ν)) ↔
    ∀ δ ν, ZFSet.pair δ ν ∈ L → Tower.Follows k f (tow D G δ) (Tower.ev G ν) := by
  have eq (δ ν) (hx : ZFSet.pair δ ν ∈ L) :
      Tower.Follows k f (tow D (Orbit.move P(hβ) A g G) δ)
        (Tower.ev (Orbit.move P(hβ) A g G) (rename (apply A g) ν)) ↔
      Tower.Follows k f (tow D G δ) (Tower.ev G ν) := by
    have hδ := (Tower.pair_mem_low.mp (hl.symm ▸ hx)).2
    rw [s.permutation hs hβ h hg hG (ok.level L hL _ _ hx),
      eval h hg (ok.closed _ hb L hL δ hδ ν hx)]
  refine ⟨fun hu δ ν hx ↦ (eq δ ν hx).mp (hu _ _ (mem_translate.mpr ⟨_, _, hx, rfl⟩)),
    fun hu δ ν hx ↦ ?_⟩
  obtain ⟨δ', μ, hm, he⟩ := mem_translate.mp hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact (eq _ _ hm).mpr (hu _ _ hm)

private theorem valid (s : Stable V D A u) (hs : Shifts V A C u)
    (ok : D.Ok V) (hβ : β ∈ κ) (hb : β ∈ D.T)
    (h : Orbit.Action P(hβ) W A) (hg : g ∈ Γ) (hG : IsGeneric P(hβ) G)
    (ha : a ∈ W) :
    Act D (Orbit.move P(hβ) A g G) β (apply (u g β) a) ↔ Act D G β a := by
  obtain ⟨hm, hl⟩ := ok.prom β hβ _ ha
  unfold Act Coh Keeps
  rw [s.stem β hb g hg _ ha, s.prom β hb g hg _ ha]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦
    or_congr (empty_iff ok hm _) (exists_congr fun δ ↦ and_congr_right fun _ ↦
      and_congr_right fun ht ↦ ?_)
  rw [s.permutation hs hβ h hg hG ht]
  exact and_congr Iff.rfl (s.follows hs ok hβ hb h hg hG hm hl)

private theorem comparison (s : Stable V D A u) (hs : Shifts V A C u)
    (ok : D.Ok V) (hβ : β ∈ κ) (hb : β ∈ D.T)
    (h : Orbit.Action P(hβ) W A) (hg : g ∈ Γ) (hG : IsGeneric P(hβ) G)
    (ha : a ∈ W) (hbf : b ∈ W) (hr : Rel D G β a b) :
    Rel D (Orbit.move P(hβ) A g G) β (apply (u g β) a) (apply (u g β) b) := by
  intro hx
  obtain ⟨⟨k, hk, hi, hp, hf⟩, h'⟩ := hr ((s.valid hs ok hβ hb h hg hG hbf).mp hx)
  obtain ⟨hm, hl⟩ := ok.prom β hβ _ hbf
  unfold Ext
  rw [s.stem β hb g hg _ ha, s.stem β hb g hg _ hbf,
    s.prom β hb g hg _ ha, s.prom β hb g hg _ hbf]
  exact ⟨⟨k, hk, hi, translate_mono _ hp, (s.follows hs ok hβ hb h hg hG hm hl).mpr hf⟩,
    h'.imp (s.valid hs ok hβ hb h hg hG ha).mpr fun he ↦
      ⟨he.1, (empty_iff ok hm _).mpr he.2⟩⟩

/-- Equivariance of the comparison of labels at a tower stage. -/
theorem equivariant (s : Stable V D A u) (hs : Shifts V A C u) (ok : D.Ok V)
    (ht : IsTower D B) (hβ : β ∈ κ) (hb : β ∈ D.T)
    (h : Orbit.Action (B.poset (B.index_lt hβ)) W A) :
    ∀ H, IsGeneric (B.poset (B.index_lt hβ)) H →
    ∀ g ∈ Γ, ∀ i ∈ W, ∀ k ∈ W, ZFSet.pair i k ∈ B.rel hβ H →
      ZFSet.pair (apply (u g β) i) (apply (u g β) k) ∈
        B.rel hβ (Orbit.move (B.poset (B.index_lt hβ)) A g H) := by
  intro H hH g hg i hi k hk hr
  refine (ht β hb hβ _ (h.generic hg hH) _ (apply_mem_codomain (hs.func g hg β) hi)
    _ (apply_mem_codomain (hs.func g hg β) hk)).mpr ?_
  exact s.comparison hs ok hβ hb h hg hH hi hk ((ht β hb hβ _ hH _ hi _ hk).mp hr)

end Stable

end TopologyByExample.Forcing.OrbitTower
