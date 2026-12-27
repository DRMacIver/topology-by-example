/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Activation
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Obstruction
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Subtree
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Watch

/-!
# The finite avoidance bound

If an obstruction were unbounded, record its pruned part as a promise
below a pattern condition keeping the root. Meeting the dense set must
leave room for this promise, but any tuple witnessing room also has
the dense-set witness it was chosen to exclude.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The level cut of a tuple between it and its root refines that root. -/
theorem cut_above (hu : u ⊆ nodes V) (h : Above u s) (hs : Level s α)
    (hle : α ⊆ β) : Above (cut V u β) s := by
  intro c hc
  obtain ⟨_, hl, d, hd, hcd⟩ := mem_cut.mp hc
  obtain ⟨b, hb, hbd⟩ := h _ hd
  exact ⟨_, hb, nodeLe_of_level (funs_of_nodes hu) hd hbd hcd ((hs _ hb).le.mono hle) hl⟩

/-- A tuple refines its cuts. -/
theorem above_restriction (hu : u ⊆ nodes V) (hl : Level u γ)
    (hβ : β ∈ aleph1In V) (hle : β ⊆ γ) : Above u (cut V u β) := by
  intro d hd
  obtain ⟨T, ht, x, hx, rfl⟩ := mem_nodes.mp (hu hd)
  have he := lev_pair.mp (hl _ hd)
  obtain ⟨y, hy, hd', hyx⟩ := exists_restrict (mem_trees.mp ht).2 hx hβ (he.symm ▸ hle)
  have hc : NodeLe (ZFSet.pair T y) (ZFSet.pair T x) := nodeLe_pair.mpr ⟨rfl, hyx⟩
  exact ⟨_, mem_cut.mpr ⟨pair_mem_nodes.mpr ⟨ht, hy⟩, lev_pair.mpr hd', _, hd, hc⟩, hc⟩

/-- The tuples admitting no dense-set witness form a subtree above
the given initial tuple. -/
theorem obstruction_subtree (P : ForcingPoset V) (hd : D ∈ V) (hp : p ∈ V)
    (hα : α ∈ aleph1In V) (hs : s ∈ fins V) (hw : Within A s) (hl : Level s α) :
    Subtree P A α s (obstruction P D p α s) := by
  refine ⟨obstruction_code P hd hp hα hs, hα, hs, hw, fun _ _ _ h ↦ ?_,
    fun _ _ _ h ↦ ?_, fun q β t h γ hγ hαγ hγβ ↦ ?_⟩
  · obtain ⟨-, -, -, hh, hβ, ht, -⟩ := gives_obstruction.mp h
    exact ⟨hh, hβ, ht⟩
  · obtain ⟨hq, -, ht, hle, -, ht', hb⟩ := gives_obstruction.mp h
    refine gives_obstruction.mpr ⟨hq, hα, hs, fun _ h ↦ h, hl, fun c hc ↦ ?_,
      fun r hr hrq h ↦ hb _ hr hrq (h.raise hl hle (mem_fins.mp ht).1 ht')⟩
    obtain ⟨T, -, x, -, rfl⟩ := mem_nodes.mp ((mem_fins.mp hs).1 hc)
    exact ⟨_, hc, nodeLe_pair.mpr ⟨rfl, fun _ h ↦ h⟩⟩
  obtain ⟨hq, -, ht, -, htβ, ht', hb⟩ := gives_obstruction.mp h
  obtain ⟨hn, hf⟩ := mem_fins.mp ht
  have hl' : Level (cut V t γ) γ := fun _ hc ↦ (mem_cut.mp hc).2.1
  refine gives_obstruction.mpr ⟨hq, hγ, cut_mem_fins (funs_of_nodes hn) hf, hαγ, hl',
    cut_above hn ht' hl hαγ, fun r hr hrq h ↦ ?_⟩
  exact hb _ hr hrq (h.raise hl' hγβ hn (above_restriction hn htβ hγ hγβ))

/-- From this level on, each indicated tuple has potential witnesses
densely in the pattern order. -/
def Sufficient (P : ForcingPoset V) (D p α s β : ZFSet.{u}) :=
  α ⊆ β ∧ ∀ t ∈ fins V, Level t β → Above t s →
    ∀ q ∈ P.P, ∃ u ∈ P.P, P.Le u q ∧ Admits P.le D p u β t

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The obstruction cannot have a surviving root. -/
theorem no_root (h : Sound P A) (hd : D ∈ M.carrier)
    (hd' : (prodPoset (poset P h.mem) P).IsDense D)
    (hp : Condition P A a F) (hα : α ∈ aleph1In M.carrier) (hb : Bound a α)
    (hs : s ∈ fins M.carrier) (hw : Within A s) (hl : Level s α) (hf : Free s a)
    (hq : q ∈ P.P) :
    ¬ Gives (prune P (obstruction P D (pack P A a F) α s)) q α s := by
  intro hroot
  have hpv := trans (conditions_mem P h.mem) ((pack_mem h.mem).mpr hp)
  have ht := obstruction_subtree P hd hpv hα hs hw hl
  have hh := ht.promise h
  have h' := hp.record (hh.activate hq) hα hb (room_activate hh hroot hf)
  obtain ⟨d, hdD, hd⟩ := hd' _ (ZFSet.pair_mem_prod.mpr ⟨(pack_mem h.mem).mpr h', hq⟩)
  obtain ⟨r, hr, v, hv, rfl⟩ := ZFSet.mem_prod.mp hd.mem_left
  obtain ⟨b, H, rfl⟩ := unpack hr
  obtain ⟨hr', hvq⟩ := prodPoset_le_iff.mp hd
  obtain ⟨hr, -, hab, hfh⟩ := pack_le.mp hr'
  obtain ⟨β, hβ, hb', hroom⟩ := hr.room
  obtain ⟨u, hu, huv, t, ht', htu, htf⟩ := hroom _ (hfh (ZFSet.mem_insert _ _)) v hv
  have ht'' := (gives_activate.mp htu).resolve_right fun hn ↦
    hn.2.2.2 ⟨_, hu, .refl hu, huv.trans hvq⟩
  have hbl := (gives_obstruction.mp ((gives_prune ht.toCode).mp ht'').1).2.2.2.2.2.2
  have hfur : Further (pack P A b H) (pack P A a F) :=
    further_iff.mpr ⟨hab, fun _ h ↦ hfh (ZFSet.mem_insert_of_mem _ h)⟩
  exact hbl _ hu (.refl hu) ⟨_, hdD, _, _, rfl, hfur, huv, _, _, rfl, _, _, rfl, hb', htf⟩

/-- A uniform countable level at which all refinements of the
initial free tuple can be protected while meeting the dense set. -/
theorem sufficient (h : Sound P A) (hd : D ∈ M.carrier)
    (hd' : (prodPoset (poset P h.mem) P).IsDense D)
    (hp : Condition P A a F) (hα : α ∈ aleph1In M.carrier) (hb : Bound a α)
    (hs : s ∈ fins M.carrier) (hw : Within A s) (hl : Level s α) (hf : Free s a) :
    ∃ β ∈ aleph1In M.carrier, Sufficient P D (pack P A a F) α s β := by
  have hpv := trans (conditions_mem P h.mem) ((pack_mem h.mem).mpr hp)
  have ht := obstruction_subtree P hd hpv hα hs hw hl
  obtain ⟨β, hβ, hle, hh⟩ := ht.bounded h.ccc
    (fun _ hq ↦ no_root h hd hd' hp hα hb hs hw hl hf hq)
  refine ⟨β, hβ, hle, fun t ht hl' hts q hq ↦ ?_⟩
  by_contra hn
  exact hh _ hq _ ht (gives_obstruction.mpr ⟨hq, hβ, ht, hle, hl', hts,
    fun r hr hrq he ↦ hn ⟨r, hr, hrq, he⟩⟩)

end TopologyByExample.Forcing.CaptureMarks
