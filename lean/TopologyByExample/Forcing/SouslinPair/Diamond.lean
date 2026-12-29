/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Poset.Product
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.SouslinPair.Coherent
public import TopologyByExample.Forcing.SouslinPair.Doubling

/-!
# Two Souslin trees with a ccc product

Diamond gives a normal Souslin tree closed under merging two nodes of one
level. The even and the odd halves of its nodes form two normal trees, and
any pair of nodes of these is coded by a node of the original tree. The
coding is a set of the ground model. Hence in every extension with the same
first uncountable cardinal which keeps the original tree Souslin, both
halves are Souslin and their product satisfies the countable chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace SouslinPair

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {W : ZFSet.{u}}
  {α β γ s t w x y z ξ η b c : ZFSet.{u}}

/-- Choice of the even or the odd half: an injection of the countable ordinals which
sends each index to the corresponding even ordinal or to its successor. -/
structure Track (M : Set ZFSet.{u}) [TransitiveModel M] (h : ZFSet.{u} → ZFSet.{u}) :
    Prop where
  /-- The graph belongs to the model. -/
  graph : ∃ g ∈ M, ∀ ξ ∈ aleph1In M, ∀ η, ZFSet.pair ξ η ∈ g ↔ η = h ξ
  /-- The entry selected at each index. -/
  cases : ∀ α, h α = double M α ∨ h α = insert (double M α) (double M α)

/-- The selected entry lies below the doubling of any greater index. -/
theorem Track.lt {h} (H : Track M h) (hα : α ∈ aleph1In M) (hξ : ξ ∈ α) :
    h ξ ∈ double M α := by
  rcases H.cases ξ with he | he <;> rw [he]
  · exact double_lt hα hξ
  exact succ_double_lt hα hξ

/-- Reading the even entries. -/
theorem track_even : Track M (double M) :=
  ⟨⟨_, doubleGraph_mem, fun _ hξ _ ↦ mem_doubleGraph hξ⟩, fun _ ↦ Or.inl rfl⟩

/-- Reading the odd entries. -/
theorem track_odd : Track M (fun α ↦ insert (double M α) (double M α)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  refine ⟨⟨ZFSet.pairSep (fun ξ η ↦ ∃ δ ∈ aleph1In M, ZFSet.pair ξ δ ∈ doubleGraph M ∧
    η = insert δ δ) (aleph1In M) (aleph1In M), pairSep_mem ((DefinablePred.bex_const ht h1
      ((Delta0Pred.pair_mem_const ht hn doubleGraph_mem 1 0).and
        (Delta0Pred.isSucc ht hn 0 2)).toDefinable).of_iff fun _ _ ↦ Iff.rfl) h1 h1,
    fun ξ hξ η ↦ ?_⟩, fun _ ↦ Or.inr rfl⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨ξ', hξ', η', -, he, δ, -, hδ, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [h, (mem_doubleGraph hξ).mp hδ]
  rintro rfl
  exact ⟨ξ, hξ, _, isLimitOrdinal_aleph1In.2.2 _ (double_mem hξ), rfl, _, double_mem hξ,
    (mem_doubleGraph hξ).mpr rfl, rfl⟩

/-- The first sequence is read off from the second along the function `h`. -/
@[expose] def Proj (h : ZFSet.{u} → ZFSet.{u}) (s w : ZFSet.{u}) : Prop :=
  ∀ ξ b, ZFSet.pair ξ b ∈ s → ZFSet.pair (h ξ) b ∈ w

/-- The first sequence is part of the half of the second selected by `h`. -/
@[expose] def Lies (M : Set ZFSet.{u}) [TransitiveModel M] (h : ZFSet.{u} → ZFSet.{u})
    (s w : ZFSet.{u}) : Prop :=
  ∃ γ ∈ aleph1In M, ∃ α ∈ aleph1In M, α ⊆ γ ∧ Bin (double M γ) w ∧ Bin α s ∧ Proj h s w

/-- Lying along a chosen half is definable. -/
theorem lies_def {h} (H : Track M h) : Definable2 M (Lies M h) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  obtain ⟨g, hg, hgm⟩ := H.graph
  refine (DefinablePred.bex_const ht h1 (DefinablePred.bex_const ht h1
    ((DefinablePred.ball ht 0 (DefinablePred.mem hn 0 2)).and
      (DefinablePred.bex_const ht h1 ((Delta0Pred.pair_mem_const ht hn (doubleGraph_mem (M := M))
        2 0).toDefinable.and ((bin_def 0 4).and ((bin_def 1 3).and
          (DefinablePred.ball ht 3 (DefinablePred.bex_const ht h1 (DefinablePred.bex_const ht
            zfNat_two_mem (DefinablePred.bex_const ht h1 ((Delta0Pred.isPair ht hn 2 1 3).and
              ((Delta0Pred.pair_mem_const ht hn hg 2 0).and
                (Delta0Pred.pair_mem ht hn 0 1 8))).toDefinable))))))))))).of_iff fun ρ _ ↦ ?_
  change (∃ γ ∈ aleph1In M, ∃ α ∈ aleph1In M, (∀ ξ ∈ α, ξ ∈ γ) ∧ ∃ δ ∈ aleph1In M,
    ZFSet.pair γ δ ∈ doubleGraph M ∧ Bin δ (ρ 1) ∧ Bin α (ρ 0) ∧ ∀ p ∈ ρ 0,
      ∃ ξ ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2, ∃ η ∈ aleph1In M, p = ZFSet.pair ξ b ∧
        ZFSet.pair ξ η ∈ g ∧ ZFSet.pair η b ∈ ρ 1) ↔ Lies M h (ρ 0) (ρ 1)
  refine exists_congr fun γ ↦ and_congr_right fun hγ ↦ exists_congr fun α ↦
    and_congr_right fun hα ↦ ⟨?_, ?_⟩
  · rintro ⟨hs, δ, -, hd, hw, hb, hp⟩
    obtain rfl := (mem_doubleGraph hγ).mp hd
    refine ⟨fun _ h ↦ hs _ h, hw, hb, fun ξ b hz ↦ ?_⟩
    obtain ⟨ξ', hξ, b', -, η, -, he, hη, hz'⟩ := hp _ hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [← (hgm ξ hξ η).mp hη]
  rintro ⟨hs, hw, hb, hp⟩
  refine ⟨fun _ h ↦ hs h, _, double_mem hγ, (mem_doubleGraph hγ).mpr rfl, hw, hb,
    fun p hz ↦ ?_⟩
  obtain ⟨ξ, hξ, b, hb', rfl⟩ := hb.cases hz
  have hξ1 := isOrdinal_aleph1In.isTransitive.mem_trans hξ hα
  exact ⟨ξ, hξ1, b, hb', _, isOrdinal_aleph1In.isTransitive.mem_trans (H.lt hα hξ)
    (double_mem hα), rfl, (hgm ξ hξ1 _).mpr rfl, hp ξ b hz⟩

/-- A node of even length determines a sequence of half its length. -/
theorem exists_half {h} (H : Track M h) (hα : α ∈ aleph1In M) (hw : w ∈ M)
    (hb : Bin (double M α) w) : ∃ s ∈ M, Bin α s ∧ Proj h s w := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨g, hg, hgm⟩ := H.graph
  let s := ZFSet.pairSep (fun ξ b ↦ ∃ η ∈ aleph1In M, ZFSet.pair ξ η ∈ g ∧ ZFSet.pair η b ∈ w)
    α (zfNat.{u} 2)
  have hs : s ∈ M := pairSep_mem ((DefinablePred.bex_const ht h1
    ((Delta0Pred.pair_mem_const ht hn hg 1 0).and
      (Delta0Pred.pair_mem_const ht hn hw 0 2)).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
    (ht h1 hα) zfNat_two_mem
  have hm {ξ b} (hz : ZFSet.pair ξ b ∈ s) : ZFSet.pair (h ξ) b ∈ w := by
    obtain ⟨ξ', hξ, b', -, he, η, -, hη, hz⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [← (hgm ξ (ho.isTransitive.mem_trans hξ hα) η).mp hη]
  refine ⟨s, hs, .mk (fun z hz ↦ ?_) (fun ξ hξ ↦ ?_) fun ξ b c hz hz' ↦ hb.uniq (hm hz) (hm hz'),
    fun ξ b hz ↦ hm hz⟩
  · obtain ⟨ξ, hξ, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨ξ, hξ, b, hb, rfl⟩
  have hl := H.lt hα hξ
  obtain ⟨b, hz⟩ := hb.total hl
  exact ⟨b, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, b, hb.digit hz, rfl, _,
    ho.isTransitive.mem_trans hl (double_mem hα),
    (hgm ξ (ho.isTransitive.mem_trans hξ hα) _).mpr rfl, hz⟩⟩

/-- Projection preserves the initial segment relation. -/
theorem proj_subset {h} (hs : Bin α s) (ht : Bin β t) (hx : Bin γ x) (hαβ : α ⊆ β)
    (hsw : Proj h s w) (htx : Proj h t x) (hwx : w ⊆ x) : s ⊆ t := by
  intro z hz
  obtain ⟨ξ, hξ, b, -, rfl⟩ := hs.cases hz
  obtain ⟨c, hc⟩ := ht.total (hαβ hξ)
  rwa [hx.uniq (hwx (hsw _ _ hz)) (htx _ _ hc)]

/-- The tree of halves of nodes. -/
private noncomputable def halves (M : Set ZFSet.{u}) [TransitiveModel M]
    (h : ZFSet.{u} → ZFSet.{u}) (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ w ∈ W, Lies M h s w) (binSeqsIn M)

private theorem halves_mem {h} (H : Track M h) (hW : W ∈ M) : halves M h W ∈ M :=
  sep_mem_of_definable ((DefinablePred.bex_const TransitiveModel.trans hW
    ((lies_def H).reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) binSeqsIn_mem

private theorem mem_halves {h} : s ∈ halves M h W ↔ s ∈ M ∧ ∃ w ∈ W, Lies M h s w := by
  refine ZFSet.mem_sep.trans ?_
  rw [mem_binSeqsIn]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨hs, w, hw, h⟩ ↦
    ⟨⟨hs, h.elim fun _ h ↦ h.2.imp fun _ h ↦ ⟨h.1, h.2.2.2.1⟩⟩, w, hw, h⟩⟩

/-- Restriction of a node of a normal tree. -/
theorem NormalTree.cut (hT : NormalTree (aleph1In M) W) (hw : w ∈ W) (hb : Bin β w)
    (hβ : β ∈ aleph1In M) (h : α ⊆ β) (hα : α ∈ aleph1In M) :
    restrictBin w α ∈ W ∧ Bin α (restrictBin w α) := by
  have ho := isOrdinal_aleph1In (M := M)
  refine ⟨?_, restrictBin_isFunc h hb⟩
  rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h' | rfl | h'
  · exact hT.2.2.1 w hw α (hb.dom_eq.symm ▸ h')
  · rwa [restrictBin_eq_self hb]
  exact (ZFSet.mem_irrefl _ (h h')).elim

/-- Extension of a node of a normal tree. -/
theorem NormalTree.extend (hT : NormalTree (aleph1In M) W) (hw : w ∈ W) (hb : Bin α w)
    (hβ : β ∈ aleph1In M) (h : α ⊆ β) : ∃ x ∈ W, Bin β x ∧ w ⊆ x := by
  obtain ⟨x, hx, hd, hwx⟩ := hT.2.2.2.2 w hw β hβ (hb.dom_eq.symm ▸ h)
  obtain ⟨γ, -, hγ⟩ := hT.1 x hx
  exact ⟨x, hx, hd ▸ hγ.dom_eq.symm ▸ hγ, hwx⟩

private theorem exists_tight {h} (H : Track M h) (hT : NormalTree (aleph1In M) W)
    (hs : s ∈ halves M h W) :
    ∃ α ∈ aleph1In M, Bin α s ∧ ∃ w ∈ W, Bin (double M α) w ∧ Proj h s w := by
  obtain ⟨-, w, hw, γ, hγ, α, hα, hαγ, hwb, hsb, hp⟩ := mem_halves.mp hs
  obtain ⟨hcW, hcb⟩ := hT.cut hw hwb (double_mem hγ) (double_mono hγ hα hαγ) (double_mem hα)
  exact ⟨α, hα, hsb, _, hcW, hcb, fun ξ b hz ↦
    (mem_cut hwb).mpr ⟨hp ξ b hz, H.lt hα (hsb.idx hz)⟩⟩

private theorem half_mem {h} (H : Track M h) (hW : W ∈ M) (hw : w ∈ W)
    (hα : α ∈ aleph1In M) (hb : Bin (double M α) w) :
    ∃ s ∈ halves M h W, Bin α s ∧ Proj h s w := by
  obtain ⟨s, hs, hsb, hp⟩ := exists_half H hα (trans hW hw) hb
  exact ⟨s, mem_halves.mpr ⟨hs, w, hw, α, hα, α, hα, fun _ h ↦ h, hb, hsb, hp⟩, hsb, hp⟩

private theorem halves_normal {h} (H : Track M h) (hW : W ∈ M)
    (hT : NormalTree (aleph1In M) W) : NormalTree (aleph1In M) (halves M h W) := by
  have ht := TransitiveModel.trans (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun s hs ↦ ?_, fun he ↦ ?_, fun s hs β hβ ↦ ?_, fun s hs b hb ↦ ?_,
    fun s hs β hβ hd ↦ ?_⟩
  · obtain ⟨α, hα, hb, -⟩ := exists_tight H hT hs
    exact ⟨α, hα, hb⟩
  · obtain ⟨w, hw⟩ := (ZFSet.eq_empty_or_nonempty W).resolve_left hT.2.1
    obtain ⟨β, hβ, hb⟩ := hT.1 w hw
    obtain ⟨x, hx, hxb⟩ : ∃ x ∈ W, Bin (double M β) x := by
      have := hT.cut hw hb hβ (ZFSet.empty_subset _) hz
      obtain ⟨x, hx, hxb, -⟩ := hT.extend this.1 this.2 (double_mem hβ) (ZFSet.empty_subset _)
      exact ⟨x, hx, hxb⟩
    obtain ⟨s, hs, -⟩ := half_mem H hW hx hβ hxb
    exact (ZFSet.eq_empty _).mp he s hs
  · obtain ⟨α, hα, hsb, w, hw, hwb, hp⟩ := exists_tight H hT hs
    rw [hsb.dom_eq] at hβ
    have hβ1 := ho.isTransitive.mem_trans hβ hα
    have hβα := (ho.mem hα).isTransitive _ hβ
    exact mem_halves.mpr ⟨restrictBin_mem (mem_halves.mp hs).1 (ht aleph1In_mem hβ1), w, hw,
      α, hα, β, hβ1, hβα, hwb, restrictBin_isFunc hβα hsb,
      fun ξ b hz ↦ hp ξ b (restrictBin_subset _ _ hz)⟩
  · obtain ⟨α, hα, hsb, w, hw, hwb, hp⟩ := exists_tight H hT hs
    have hd := double_mem hα
    have hb₁ := insert_bin_isFunc (ho.mem hd) hwb hb
    have hw₁ := hT.2.2.2.1 w hw b hb
    rw [hwb.dom_eq] at hw₁
    have hw₂ := hT.2.2.2.1 _ hw₁ b hb
    rw [dom_eq_of_isFunc hb₁] at hw₂
    have hb₂ := insert_bin_isFunc (ho.mem (isLimitOrdinal_aleph1In.2.2 _ hd)) hb₁ hb
    rw [← double_succ hα] at hb₂
    rw [hsb.dom_eq]
    have hs1 := isLimitOrdinal_aleph1In.2.2 α hα
    refine mem_halves.mpr ⟨insert_mem (pair_mem (ht aleph1In_mem hα) (ht zfNat_two_mem hb))
      (mem_halves.mp hs).1, _, hw₂, _, hs1, _, hs1, fun _ h ↦ h, hb₂,
      insert_bin_isFunc (ho.mem hα) hsb hb, fun ξ c hz ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hz with hz | hz
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
      rcases H.cases ξ with he | he <;> rw [he]
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
      exact ZFSet.mem_insert _ _
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hp ξ c hz))
  · obtain ⟨α, hα, hsb, w, hw, hwb, hp⟩ := exists_tight H hT hs
    rw [hsb.dom_eq] at hd
    obtain ⟨x, hx, hxb, hwx⟩ := hT.extend hw hwb (double_mem hβ) (double_mono hβ hα hd)
    obtain ⟨t, htS, htb, htp⟩ := half_mem H hW hx hβ hxb
    exact ⟨t, htS, htb.dom_eq, proj_subset hsb htb hxb hd hp htp hwx⟩

/-- Sequences lying in the halves of nested nodes have a common extension. -/
private theorem lies_common {h} (H : Track M h) (hW : W ∈ M) (hx : x ∈ W) (hwx : w ⊆ x)
    (hs : Lies M h s w) (ht : Lies M h t x) :
    ∃ v ∈ halves M h W, s ⊆ v ∧ t ⊆ v := by
  obtain ⟨γ, hγ, α, -, hαγ, hwb, hsb, hsp⟩ := hs
  obtain ⟨δ, hδ, β, -, hβδ, hxb, htb, htp⟩ := ht
  obtain ⟨v, hv, hvb, hvp⟩ := half_mem H hW hx hδ hxb
  have hγδ := subset_of_double_subset hδ hγ (hwb.dom_subset hxb hwx)
  exact ⟨v, hv, proj_subset hsb hvb hxb (fun _ h ↦ hγδ (hαγ h)) hsp hvp hwx,
    proj_subset htb hvb hxb hβδ htp hvp fun _ h ↦ h⟩

/-- Every pair of an even and an odd half is coded by one node. -/
private theorem exists_code (hW : W ∈ M) (hT : NormalTree (aleph1In M) W)
    (hm : ∀ α ∈ aleph1In M, ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ M,
      Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ W)
    (hs : s ∈ halves M (double M) W)
    (ht : t ∈ halves M (fun α ↦ insert (double M α) (double M α)) W) :
    ∃ w ∈ W, Lies M (double M) s w ∧ Lies M (fun α ↦ insert (double M α) (double M α)) t w := by
  have htr := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨α, hα, hsb, w, hw, hwb, hsp⟩ := exists_tight track_even hT hs
  obtain ⟨β, hβ, htb, v, hv, hvb, htp⟩ := exists_tight track_odd hT ht
  obtain ⟨γ, hγ, hαγ, hβγ⟩ : ∃ γ ∈ aleph1In M, α ⊆ γ ∧ β ⊆ γ := by
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
    · exact ⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨x, hx, hxb, hwx⟩ := hT.extend hw hwb (double_mem hγ) (double_mono hγ hα hαγ)
  obtain ⟨y, hy, hyb, hvy⟩ := hT.extend hv hvb (double_mem hγ) (double_mono hγ hβ hβγ)
  let E := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In M, ∃ δ ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair ξ δ ∈ doubleGraph M ∧ p = ZFSet.pair δ b) (x ∪ y)
  have hE : E ∈ M := sep_mem_of_definable ((DefinablePred.bex_const htr h1
    (DefinablePred.bex_const htr h1 (DefinablePred.bex_const htr zfNat_two_mem
      ((Delta0Pred.pair_mem_const htr hn doubleGraph_mem 2 1).and
        (Delta0Pred.isPair htr hn 1 0 3)).toDefinable))).of_iff fun _ _ ↦ Iff.rfl)
    (union_mem (htr hW hx) (htr hW hy))
  have hEm {η b} (hη : η ∈ double M γ) (hb : b ∈ zfNat.{u} 2) (hz : ZFSet.pair η b ∈ x ∪ y) :
      ZFSet.pair η b ∈ E ↔ ∃ ξ ∈ aleph1In M, η = double M ξ := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, ξ, hξ, δ, -, c, -, hδ, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ξ, hξ, (mem_doubleGraph hξ).mp hδ⟩
    rintro ⟨ξ, hξ, rfl⟩
    exact ⟨hz, ξ, hξ, _, double_mem hξ, b, hb, (mem_doubleGraph hξ).mpr rfl, rfl⟩
  let z := (x ∩ E) ∪ (y \ E)
  have hzM : z ∈ M := union_mem (inter_mem (htr hW hx) hE) (sdiff_mem (htr hW hy) hE)
  have hzm (p) : p ∈ z ↔ (p ∈ x ∧ p ∈ E) ∨ (p ∈ y ∧ p ∉ E) := by
    rw [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]
  have hev {ξ b} (hξ : ξ ∈ γ) (hp : ZFSet.pair (double M ξ) b ∈ x) :
      ZFSet.pair (double M ξ) b ∈ z :=
    (hzm _).mpr (Or.inl ⟨hp, (hEm (double_lt hγ hξ) (hxb.digit hp)
      (ZFSet.mem_union.mpr (Or.inl hp))).mpr ⟨ξ, ho.isTransitive.mem_trans hξ hγ, rfl⟩⟩)
  have hod {ξ b} (hξ : ξ ∈ γ) (hp : ZFSet.pair (insert (double M ξ) (double M ξ)) b ∈ y) :
      ZFSet.pair (insert (double M ξ) (double M ξ)) b ∈ z := by
    refine (hzm _).mpr (Or.inr ⟨hp, fun h ↦ ?_⟩)
    obtain ⟨η, hη, he⟩ := (hEm (succ_double_lt hγ hξ) (hyb.digit hp)
      (ZFSet.mem_union.mpr (Or.inr hp))).mp h
    exact double_ne_succ hη (ho.isTransitive.mem_trans hξ hγ) he.symm
  have hsub : z ⊆ x ∪ y := fun p hp ↦
    ZFSet.mem_union.mpr (((hzm p).mp hp).imp And.left And.left)
  have hzb : Bin (double M γ) z := by
    refine .mk (fun p hp ↦ ?_) (fun η hη ↦ ?_) fun η b c hb hc ↦ ?_
    · exact (ZFSet.mem_union.mp (hsub hp)).elim hxb.cases hyb.cases
    · obtain ⟨ξ, hξ, rfl | rfl⟩ := double_cases hγ hη
      · obtain ⟨b, hb⟩ := hxb.total hη
        exact ⟨b, hev hξ hb⟩
      obtain ⟨b, hb⟩ := hyb.total hη
      exact ⟨b, hod hξ hb⟩
    have key {b c} (hb : ZFSet.pair η b ∈ x ∧ ZFSet.pair η b ∈ E)
        (hc : ZFSet.pair η c ∈ y ∧ ZFSet.pair η c ∉ E) : False :=
      hc.2 ((hEm (hyb.idx hc.1) (hyb.digit hc.1) (ZFSet.mem_union.mpr (Or.inr hc.1))).mpr
        ((hEm (hxb.idx hb.1) (hxb.digit hb.1) (ZFSet.mem_union.mpr (Or.inl hb.1))).mp hb.2))
    rcases (hzm _).mp hb with hb | hb <;> rcases (hzm _).mp hc with hc | hc
    · exact hxb.uniq hb.1 hc.1
    · exact (key hb hc).elim
    · exact (key hc hb).elim
    exact hyb.uniq hb.1 hc.1
  exact ⟨z, hm _ (double_mem hγ) x hx y hy z hzM hxb hyb hzb hsub,
    ⟨γ, hγ, α, hα, hαγ, hzb, hsb, fun ξ b hp ↦ hev (hαγ (hsb.idx hp)) (hwx (hsp ξ b hp))⟩,
    ⟨γ, hγ, β, hβ, hβγ, hzb, htb, fun ξ b hp ↦ hod (hβγ (htb.idx hp)) (hvy (htp ξ b hp))⟩⟩

/-- A family coded by nodes of a Souslin tree, with distinct members coded by
incomparable nodes, is countable. -/
private theorem countable_of_code {A R : ZFSet.{u}} (hW : W ∈ M)
    (hS : IsBinarySouslinTreeIn M W) (hA : A ∈ M) (hR : R ∈ M)
    (ht : ∀ a ∈ A, ∃ w ∈ W, ZFSet.pair a w ∈ R)
    (hi : ∀ a ∈ A, ∀ a' ∈ A, ∀ w ∈ W, ∀ w' ∈ W, ZFSet.pair a w ∈ R → ZFSet.pair a' w' ∈ R →
      w ⊆ w' → a = a') : IsCountableIn M A := by
  have htr := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hA hW
    (P := fun a w ↦ ZFSet.pair a w ∈ R) (Delta0Pred.pair_mem_const htr hn hR 0 1).toDefinable ht
  have hval {a w} (h : ZFSet.pair a w ∈ F) : a ∈ A ∧ w ∈ W ∧ ZFSet.pair a w ∈ R := by
    obtain ⟨ha, hw⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    exact ⟨ha, hw, apply_eq_of_mem (isFunction_of_isFunc hf) h ▸ hs a ha⟩
  have hB : IsCountableIn M (ran F) := by
    refine (isBinarySouslinTreeIn_iff.mp hS).2 _ (ran_mem hF) (fun w hw ↦ ?_)
      fun w hw w' hw' hne hsub ↦ ?_
    · obtain ⟨a, ha⟩ := mem_ran.mp hw
      exact (hval ha).2.1
    obtain ⟨a, ha⟩ := mem_ran.mp hw
    obtain ⟨a', ha'⟩ := mem_ran.mp hw'
    obtain ⟨h₁, h₂, h₃⟩ := hval ha
    obtain ⟨h₁', h₂', h₃'⟩ := hval ha'
    obtain rfl := hi a h₁ a' h₁' w h₂ w' h₂' h₃ h₃' hsub
    exact hne ((isFunction_of_isFunc hf).2 _ _ _ ha ha')
  refine countable_of_relation hA (ran_mem hF) hB
    (R := fun a w ↦ ZFSet.pair a w ∈ F) (Delta0Pred.pair_mem_const htr hn hF 0 1).toDefinable
    (fun a ha ↦ ?_) fun a ha a' ha' w _ h h' ↦ ?_
  · obtain ⟨w, hw, -⟩ := hf.2 a ha
    exact ⟨w, mem_ran.mpr ⟨a, hw⟩, hw⟩
  obtain ⟨-, hw, h₁⟩ := hval h
  exact hi a ha a' ha' w hw w hw h₁ (hval h').2.2 fun _ h ↦ h

private theorem comparable {o T : ZFSet.{u}} (ho : ZFSet.IsOrdinal o) (hT : NormalTree o T)
    (hs : s ∈ T) (ht : t ∈ T) (hx : x ∈ T) (hsx : s ⊆ x) (htx : t ⊆ x) : s ⊆ t ∨ t ⊆ s := by
  obtain ⟨α, hα, hsb⟩ := hT.1 s hs
  obtain ⟨β, hβ, htb⟩ := hT.1 t ht
  obtain ⟨γ, -, hxb⟩ := hT.1 x hx
  have key {α β s t} (hs : Bin α s) (ht : Bin β t) (h : α ⊆ β) (hsx : s ⊆ x) (htx : t ⊆ x) :
      s ⊆ t := by
    intro z hz
    obtain ⟨ξ, hξ, b, -, rfl⟩ := hs.cases hz
    exact ht.mem_of_subset hxb htx (h hξ) (hsx hz)
  rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
  · exact Or.inl (key hsb htb ((ho.mem hβ).isTransitive _ h) hsx htx)
  · exact Or.inl (key hsb htb (fun _ h ↦ h) hsx htx)
  exact Or.inr (key htb hsb ((ho.mem hα).isTransitive _ h) htx hsx)

private theorem halves_souslin {N : Set ZFSet.{u}} [TransitiveModel N] {h} (H : Track M h)
    (hMN : M ⊆ N) (hω : aleph1In N = aleph1In M) (hW : W ∈ M)
    (hT : NormalTree (aleph1In M) W) (hS : IsBinarySouslinTreeIn N W) :
    IsBinarySouslinTreeIn N (halves M h W) := by
  have hN := halves_normal H hW hT
  refine isBinarySouslinTreeIn_iff.mpr ⟨hω ▸ hN, fun A hA hAS hAa ↦ ?_⟩
  let R := ZFSet.pairSep (Lies M h) (halves M h W) W
  have hR : R ∈ M := pairSep_mem (lies_def H) (halves_mem H hW) hW
  have hRm {s w} (h' : ZFSet.pair s w ∈ R) : Lies M h s w := by
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine countable_of_code (hMN hW) hS hA (hMN hR) (fun s hs ↦ ?_)
    fun s hs t ht w _ x hx hsw htx hwx ↦ ?_
  · obtain ⟨-, w, hw, h⟩ := mem_halves.mp (hAS hs)
    exact ⟨w, hw, ZFSet.mem_pairSep.mpr ⟨s, hAS hs, w, hw, rfl, h⟩⟩
  obtain ⟨v, hv, hsv, htv⟩ := lies_common H hW hx hwx (hRm hsw) (hRm htx)
  by_contra hne
  rcases comparable isOrdinal_aleph1In hN (hAS hs) (hAS ht) hv hsv htv with h | h
  · exact hAa s hs t ht hne h
  exact hAa t ht s hs (Ne.symm hne) h

end SouslinPair

open SouslinPair in
/-- **A Souslin pair from diamond.** There are trees `W`, `S` and `T` in the model, with `W`
Souslin, such that in every extension with the same first uncountable cardinal in which `W`
is still Souslin, `S` and `T` are Souslin and their product satisfies the countable chain
condition. -/
theorem diamondIn_exists_souslin_pair {M : Set ZFSet.{u}} [TransitiveModel M]
    (hD : DiamondIn M) : ∃ W ∈ M, ∃ S ∈ M, ∃ T ∈ M, IsBinarySouslinTreeIn M W ∧
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → aleph1In N = aleph1In M →
        IsBinarySouslinTreeIn N W →
        ∃ (hS : S ∈ N) (hT : T ∈ N) (hSS : IsBinarySouslinTreeIn N S)
          (hTT : IsBinarySouslinTreeIn N T),
          HasCCC N (prodPoset (souslinTreePoset S hS hSS) (souslinTreePoset T hT hTT)) := by
  have htr := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  obtain ⟨W, hW, hWS, hm⟩ := diamondIn_exists_merging_souslin hD
  have hWT := (isBinarySouslinTreeIn_iff.mp hWS).1
  let S := halves M (double M) W
  let T := halves M (fun α ↦ insert (double M α) (double M α)) W
  have hSM : S ∈ M := halves_mem track_even hW
  have hTM : T ∈ M := halves_mem track_odd hW
  refine ⟨W, hW, S, hSM, T, hTM, hWS, fun N _ hMN hω hN ↦ ?_⟩
  have hSS := halves_souslin track_even hMN hω hW hWT hN
  have hTT := halves_souslin track_odd hMN hω hW hWT hN
  refine ⟨hMN hSM, hMN hTM, hSS, hTT, fun A hA hAa ↦ ?_⟩
  let P (p w : ZFSet.{u}) : Prop := ∃ s ∈ S, ∃ t ∈ T, p = ZFSet.pair s t ∧
    Lies M (double M) s w ∧ Lies M (fun α ↦ insert (double M α) (double M α)) t w
  have hP : Definable2 M P := (DefinablePred.bex_const htr hSM (DefinablePred.bex_const htr hTM
    ((Delta0Pred.isPair htr hn 1 0 2).toDefinable.and
      (((lies_def track_even).reindex (fun | 0 => 1 | _ => 3)).and
        ((lies_def track_odd).reindex (fun | 0 => 0 | _ => 3)))))).of_iff fun _ _ ↦ Iff.rfl
  let R := ZFSet.pairSep P (ZFSet.prod S T) W
  have hR : R ∈ M := TransitiveModel.pairSep_mem hP (TransitiveModel.prod_mem hSM hTM) hW
  have hRm {p w} (h' : ZFSet.pair p w ∈ R) : P p w := by
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine countable_of_code (hMN hW) hN hA (hMN hR) (fun p hp ↦ ?_)
    fun p hp q hq w _ x hx hpw hqx hwx ↦ ?_
  · obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hAa.1 hp)
    obtain ⟨w, hw, h₁, h₂⟩ := exists_code hW hWT hm hs ht
    exact ⟨w, hw, ZFSet.mem_pairSep.mpr
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, w, hw, rfl, s, hs, t, ht, rfl, h₁, h₂⟩⟩
  obtain ⟨s, hs, t, ht, rfl, hsw, htw⟩ := hRm hpw
  obtain ⟨s', hs', t', ht', rfl, hsx, htx⟩ := hRm hqx
  obtain ⟨u, hu, hsu, hsu'⟩ := lies_common track_even hW hx hwx hsw hsx
  obtain ⟨v, hv, htv, htv'⟩ := lies_common track_odd hW hx hwx htw htx
  by_contra hne
  exact hAa.2 _ hp _ hq hne ((prodPoset_compat_iff hs ht hs' ht').mpr
    ⟨⟨u, hu, (souslinTreePoset_le_iff _ hSS).mpr ⟨hu, hs, hsu⟩,
      (souslinTreePoset_le_iff _ hSS).mpr ⟨hu, hs', hsu'⟩⟩,
    ⟨v, hv, (souslinTreePoset_le_iff _ hTT).mpr ⟨hv, ht, htv⟩,
      (souslinTreePoset_le_iff _ hTT).mpr ⟨hv, ht', htv'⟩⟩⟩)

end TopologyByExample.Forcing
