/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import Mathlib.Topology.Compactness.Compact

/-!
# Continuity of the dcpo of Scott-continuous self-maps

Let `P` be a countably based continuous dcpo with a least element whose dcpo of Scott-continuous
self-maps is continuous. Then `P` is finitely separated or a continuous L-domain.

The argument splits on Lawson compactness of `P`. In the compact case every self-map way below the
identity is finitely separated from it: a failure of a uniform local bound produces a decreasing
sequence which contradicts approximation on a principal ideal. In the non-compact case an
ultrafilter without a Lawson limit gives two Scott-open sets whose intersection is not compact, and
continuity of the function space then forces every principal ideal to be a complete lattice.

The reduction to these two cases follows the idea of Abramsky and Jung, *Domain Theory*,
Lemma 4.3.1.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0799

section Basic

variable {Q : Type*} [PartialOrder Q]

private theorem wb_le {a b : Q} (h : WayBelow a b) : a ≤ b := by
  obtain ⟨d, hd, had⟩ := h {b} (singleton_nonempty b) (directedOn_singleton b) b
    isLUB_singleton le_rfl
  rw [mem_singleton_iff] at hd
  exact hd ▸ had

private theorem wb_mono {a' a b b' : Q} (ha : a' ≤ a) (h : WayBelow a b) (hb : b ≤ b') :
    WayBelow a' b' := by
  intro D hD hdir s hs hle
  obtain ⟨d, hd, had⟩ := h D hD hdir s hs (hb.trans hle)
  exact ⟨d, hd, ha.trans had⟩

private theorem wb_bot {bot : Q} (hbot : ∀ x, bot ≤ x) (x : Q) : WayBelow bot x := by
  intro D hD _ s _ _
  obtain ⟨d, hd⟩ := hD
  exact ⟨d, hd, hbot d⟩

private theorem wb_le_of (hQ : IsContinuousDCPO Q) {x y : Q} (h : ∀ a, WayBelow a x → a ≤ y) :
    x ≤ y :=
  (hQ.2 x).2.2.2 h

private theorem wb_common (hQ : IsContinuousDCPO Q) {a b x : Q} (ha : WayBelow a x)
    (hb : WayBelow b x) : ∃ c, WayBelow c x ∧ a ≤ c ∧ b ≤ c :=
  (hQ.2 x).2.1 a ha b hb

private theorem wb_interp (hQ : IsContinuousDCPO Q) {a c : Q} (hac : WayBelow a c) :
    ∃ b, WayBelow a b ∧ WayBelow b c := by
  let I : Set Q := {w | ∃ b, WayBelow w b ∧ WayBelow b c}
  have hne : I.Nonempty := by
    obtain ⟨b, hb⟩ := (hQ.2 c).1
    obtain ⟨w, hw⟩ := (hQ.2 b).1
    exact ⟨w, b, hw, hb⟩
  have hdir : DirectedOn (· ≤ ·) I := by
    rintro w₁ ⟨b₁, h₁, hb₁⟩ w₂ ⟨b₂, h₂, hb₂⟩
    obtain ⟨b, hb, h1b, h2b⟩ := wb_common hQ hb₁ hb₂
    obtain ⟨w, hw, hw1, hw2⟩ := wb_common hQ (wb_mono le_rfl h₁ h1b) (wb_mono le_rfl h₂ h2b)
    exact ⟨w, ⟨b, hw, hb⟩, hw1, hw2⟩
  have hlub : IsLUB I c := by
    constructor
    · rintro w ⟨b, hw, hb⟩
      exact (wb_le hw).trans (wb_le hb)
    · intro u hu
      exact wb_le_of hQ fun b hb ↦ wb_le_of hQ fun w hw ↦ hu ⟨b, hw, hb⟩
  obtain ⟨d, ⟨b, hd, hb⟩, had⟩ := hac I hne hdir c hlub le_rfl
  exact ⟨b, wb_mono had hd le_rfl, hb⟩

private theorem scott_up (hQ : IsContinuousDCPO Q) (a : Q) : IsScottOpen {z | WayBelow a z} := by
  refine ⟨fun x hx y hxy ↦ wb_mono le_rfl hx hxy, fun D hD hdir s hs has ↦ ?_⟩
  obtain ⟨b, hab, hbs⟩ := wb_interp hQ has
  obtain ⟨d, hd, hbd⟩ := hbs D hD hdir s hs le_rfl
  exact ⟨d, hd, wb_mono le_rfl hab hbd⟩

private theorem scott_union {ι : Type*} (s : Set ι) (V : ι → Set Q)
    (h : ∀ i ∈ s, IsScottOpen (V i)) : IsScottOpen (⋃ i ∈ s, V i) := by
  refine ⟨fun x hx y hxy ↦ ?_, fun D hD hdir z hz hzm ↦ ?_⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion₂.2 ⟨i, hi, (h i hi).1 x hxi y hxy⟩
  · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hzm
    obtain ⟨d, hd, hdi⟩ := (h i hi).2 D hD hdir z hz hzi
    exact ⟨d, hd, mem_iUnion₂.2 ⟨i, hi, hdi⟩⟩

private theorem scott_union2 {V W : Set Q} (hV : IsScottOpen V) (hW : IsScottOpen W) :
    IsScottOpen (V ∪ W) := by
  refine ⟨fun x hx y hxy ↦ ?_, fun D hD hdir z hz hzm ↦ ?_⟩
  · exact hx.imp (fun h ↦ hV.1 x h y hxy) (fun h ↦ hW.1 x h y hxy)
  · rcases hzm with h | h
    · obtain ⟨d, hd, hdi⟩ := hV.2 D hD hdir z hz h
      exact ⟨d, hd, Or.inl hdi⟩
    · obtain ⟨d, hd, hdi⟩ := hW.2 D hD hdir z hz h
      exact ⟨d, hd, Or.inr hdi⟩

private theorem scott_not_le (a : Q) : IsScottOpen {z | ¬ z ≤ a} := by
  refine ⟨fun x hx y hxy h ↦ hx (hxy.trans h), fun D _ _ s hs hsa ↦ ?_⟩
  by_contra hc
  refine hsa (hs.2 fun d hd ↦ ?_)
  by_contra hda
  exact hc ⟨d, hd, hda⟩

private theorem finset_bound {S : Set Q} (hS : S.Nonempty) (hdir : DirectedOn (· ≤ ·) S)
    (t : Finset Q) (ht : ∀ a ∈ t, a ∈ S) : ∃ u ∈ S, ∀ a ∈ t, a ≤ u := by
  classical
  induction t using Finset.induction with
  | empty =>
    obtain ⟨u, hu⟩ := hS
    exact ⟨u, hu, by simp⟩
  | insert b t _ ih =>
    obtain ⟨u, hu, hut⟩ := ih fun a ha ↦ ht a (Finset.mem_insert_of_mem ha)
    obtain ⟨v, hv, huv, hbv⟩ := hdir u hu b (ht b (Finset.mem_insert_self b t))
    refine ⟨v, hv, fun a ha ↦ ?_⟩
    rcases Finset.mem_insert.1 ha with rfl | ha
    · exact hbv
    · exact (hut a ha).trans huv

private theorem mkSC {R : Type*} [PartialOrder R] {f : Q → R} (hm : Monotone f)
    (h : ∀ D : Set Q, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : Q, IsLUB D s →
      ∀ w, (∀ d ∈ D, f d ≤ w) → f s ≤ w) : IsScottContinuous f := by
  refine ⟨hm, fun D hD hdir s hs ↦ ⟨?_, fun w hw ↦ ?_⟩⟩
  · rintro _ ⟨d, hd, rfl⟩
    exact hm (hs.1 hd)
  · exact h D hD hdir s hs w fun d hd ↦ hw (mem_image_of_mem f hd)

private theorem constSC (v : Q) : IsScottContinuous (fun _ : Q ↦ v) := by
  refine mkSC monotone_const fun D hD _ _ _ w hw ↦ ?_
  obtain ⟨d, hd⟩ := hD
  exact hw d hd

end Basic

section Maps

variable {P : Type} [PartialOrder P]

private abbrev E (P : Type) [PartialOrder P] := {f : P → P // IsScottContinuous f}

private abbrev idE : E P :=
  ⟨id, mkSC monotone_id fun _ _ _ _ hs _ hw ↦ hs.2 hw⟩

/-- Directed suprema of Scott-continuous self-maps are computed pointwise. -/
private theorem ptwise (hP : IsContinuousDCPO P) {D : Set (E P)} (hD : D.Nonempty)
    (hdir : DirectedOn (· ≤ ·) D) {s : E P} (hs : IsLUB D s) (x : P) (w : P)
    (hw : ∀ f ∈ D, f.val x ≤ w) : s.val x ≤ w := by
  have hdirx : ∀ x : P, DirectedOn (· ≤ ·) ((fun f : E P ↦ f.val x) '' D) := by
    rintro x _ ⟨f, hf, rfl⟩ _ ⟨g, hg, rfl⟩
    obtain ⟨h, hh, hfh, hgh⟩ := hdir f hf g hg
    exact ⟨h.val x, mem_image_of_mem _ hh, hfh x, hgh x⟩
  have hex : ∀ x : P, ∃ v, IsLUB ((fun f : E P ↦ f.val x) '' D) v := fun x ↦
    hP.1 _ (hD.image _) (hdirx x)
  choose G hG using hex
  have hle : ∀ f ∈ D, ∀ x, f.val x ≤ G x := fun f hf x ↦ (hG x).1 (mem_image_of_mem _ hf)
  have hleast : ∀ x v, (∀ f ∈ D, f.val x ≤ v) → G x ≤ v := by
    intro x v hv
    refine (hG x).2 ?_
    rintro _ ⟨f, hf, rfl⟩
    exact hv f hf
  have hGsc : IsScottContinuous G := by
    refine mkSC (fun a b hab ↦ hleast a _ fun f hf ↦ (f.property.1 hab).trans (hle f hf b))
      fun T hT hTd t ht v hv ↦ hleast t v fun f hf ↦ ?_
    refine (f.property.2 T hT hTd t ht).2 ?_
    rintro _ ⟨d, hd, rfl⟩
    exact (hle f hf d).trans (hv d hd)
  have : s ≤ ⟨G, hGsc⟩ := hs.2 fun f hf x ↦ hle f hf x
  exact (this x).trans (hleast x w hw)

private theorem wbE (hE : IsContinuousDCPO (E P)) {k H : E P} (hk : WayBelow k H)
    {D : Set (E P)} (hD : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D)
    (h : ∀ x w, (∀ f ∈ D, f.val x ≤ w) → H.val x ≤ w) : ∃ d ∈ D, k ≤ d := by
  obtain ⟨s, hs⟩ := hE.1 D hD hdir
  exact hk D hD hdir s hs fun x ↦ h x _ fun f hf ↦ hs.1 hf x

/-- Approximation on a principal ideal. -/
private theorem ideal (hP : IsContinuousDCPO P) (hE : IsContinuousDCPO (E P)) {k H : E P}
    (hk : WayBelow k H) (x : P) :
    ∃ R b : E P, (∀ z, z ≤ x → R.val z = H.val z) ∧ (∀ z, ¬ z ≤ x → R.val z = H.val x) ∧
      WayBelow b R ∧ ∀ z, z ≤ x → k.val z ≤ b.val z := by
  classical
  have hRle : ∀ z, (if z ≤ x then H.val z else H.val x) ≤ H.val x := by
    intro z
    split_ifs with h
    · exact H.property.1 h
    · exact le_rfl
  have hRsc : IsScottContinuous fun z ↦ if z ≤ x then H.val z else H.val x := by
    refine mkSC (fun a b hab ↦ ?_) fun D hD hdir s hs w hw ↦ ?_
    · by_cases hb : b ≤ x
      · simp only [ite_eq_left hb, ite_eq_left (hab.trans hb)]
        exact H.property.1 hab
      · simp only [ite_eq_right hb]
        exact hRle a
    · by_cases hsx : s ≤ x
      · simp only [ite_eq_left hsx]
        refine (H.property.2 D hD hdir s hs).2 ?_
        rintro _ ⟨d, hd, rfl⟩
        have := hw d hd
        rwa [ite_eq_left ((hs.1 hd).trans hsx)] at this
      · simp only [ite_eq_right hsx]
        have : ∃ d ∈ D, ¬ d ≤ x := by
          by_contra hc
          refine hsx (hs.2 fun d hd ↦ ?_)
          by_contra h
          exact hc ⟨d, hd, h⟩
        obtain ⟨d, hd, hdx⟩ := this
        have := hw d hd
        rwa [ite_eq_right hdx] at this
  let R : E P := ⟨_, hRsc⟩
  have hGsc : ∀ b : E P, b ≤ R → IsScottContinuous fun z ↦ if z ≤ x then b.val z else H.val z := by
    intro b hb
    have hbH : ∀ z, z ≤ x → b.val z ≤ H.val z := fun z hz ↦
      (hb z).trans_eq (ite_eq_left hz)
    refine mkSC (fun a c hac ↦ ?_) fun D hD hdir s hs w hw ↦ ?_
    · by_cases hc : c ≤ x
      · simp only [ite_eq_left hc, ite_eq_left (hac.trans hc)]
        exact b.property.1 hac
      · simp only [ite_eq_right hc]
        split_ifs with ha
        · exact (hbH a ha).trans (H.property.1 hac)
        · exact H.property.1 hac
    · by_cases hsx : s ≤ x
      · simp only [ite_eq_left hsx]
        refine (b.property.2 D hD hdir s hs).2 ?_
        rintro _ ⟨d, hd, rfl⟩
        have := hw d hd
        rwa [ite_eq_left ((hs.1 hd).trans hsx)] at this
      · simp only [ite_eq_right hsx]
        have : ∃ d ∈ D, ¬ d ≤ x := by
          by_contra hc
          refine hsx (hs.2 fun d hd ↦ ?_)
          by_contra h
          exact hc ⟨d, hd, h⟩
        obtain ⟨d, hd, hdx⟩ := this
        refine (H.property.2 D hD hdir s hs).2 ?_
        rintro _ ⟨c, hc, rfl⟩
        obtain ⟨e, he, hce, hde⟩ := hdir c hc d hd
        have hex : ¬ e ≤ x := fun h ↦ hdx (hde.trans h)
        have := hw e he
        rw [ite_eq_right hex] at this
        exact (H.property.1 hce).trans this
  let 𝒜 : Set (E P) := {g | ∃ b : E P, WayBelow b R ∧
    ∀ z, g.val z = if z ≤ x then b.val z else H.val z}
  have hmk : ∀ b : E P, WayBelow b R → ∃ g ∈ 𝒜, ∀ z, g.val z = if z ≤ x then b.val z else H.val z :=
    fun b hb ↦ ⟨⟨_, hGsc b (wb_le hb)⟩, ⟨b, hb, fun _ ↦ rfl⟩, fun _ ↦ rfl⟩
  have h𝒜ne : 𝒜.Nonempty := by
    obtain ⟨b, hb⟩ := (hE.2 R).1
    obtain ⟨g, hg, _⟩ := hmk b hb
    exact ⟨g, hg⟩
  have h𝒜dir : DirectedOn (· ≤ ·) 𝒜 := by
    rintro g₁ ⟨b₁, hb₁, hg₁⟩ g₂ ⟨b₂, hb₂, hg₂⟩
    obtain ⟨b, hb, h1, h2⟩ := wb_common hE hb₁ hb₂
    obtain ⟨g, hg, hgz⟩ := hmk b hb
    refine ⟨g, hg, fun z ↦ ?_, fun z ↦ ?_⟩
    · rw [hg₁, hgz]
      split_ifs
      · exact h1 z
      · exact le_rfl
    · rw [hg₂, hgz]
      split_ifs
      · exact h2 z
      · exact le_rfl
  obtain ⟨g, ⟨b, hb, hg⟩, hkg⟩ := wbE hE hk h𝒜ne h𝒜dir (by
    intro z w hw
    by_cases hz : z ≤ x
    · have h1 : R.val z ≤ w := by
        refine ptwise hP (hE.2 R).1 (hE.2 R).2.1 (hE.2 R).2.2 z w fun b hb ↦ ?_
        obtain ⟨g, hg, hgz⟩ := hmk b hb
        have := hw g hg
        rwa [hgz, ite_eq_left hz] at this
      exact (ite_eq_left hz).symm.trans_le h1
    · obtain ⟨g, hg⟩ := h𝒜ne
      have := hw g hg
      obtain ⟨b, _, hgz⟩ := hg
      rwa [hgz, ite_eq_right hz] at this)
  refine ⟨R, b, fun z hz ↦ ite_eq_left hz, fun z hz ↦ ite_eq_right hz, hb, fun z hz ↦ ?_⟩
  have := hkg z
  rwa [hg, ite_eq_left hz] at this

private theorem app_wb (hP : IsContinuousDCPO P) (hE : IsContinuousDCPO (E P)) {k H : E P}
    (hk : WayBelow k H) (x : P) : WayBelow (k.val x) (H.val x) := by
  obtain ⟨R, b, hR1, hR2, hb, hkb⟩ := ideal hP hE hk x
  let 𝒜 : Set (E P) := (fun v ↦ ⟨fun _ ↦ v, constSC v⟩) '' {v | WayBelow v (H.val x)}
  have h𝒜ne : 𝒜.Nonempty := (hP.2 (H.val x)).1.image _
  have h𝒜dir : DirectedOn (· ≤ ·) 𝒜 := by
    rintro _ ⟨v, hv, rfl⟩ _ ⟨v', hv', rfl⟩
    obtain ⟨c, hc, h1, h2⟩ := wb_common hP hv hv'
    exact ⟨_, mem_image_of_mem _ hc, fun _ ↦ h1, fun _ ↦ h2⟩
  have hRx : ∀ z, R.val z ≤ H.val x := by
    intro z
    by_cases hz : z ≤ x
    · rw [hR1 z hz]
      exact H.property.1 hz
    · rw [hR2 z hz]
  obtain ⟨_, ⟨v, hv, rfl⟩, hbv⟩ := wbE hE hb h𝒜ne h𝒜dir (by
    intro z w hw
    refine (hRx z).trans (wb_le_of hP fun v hv ↦ ?_)
    exact hw _ (mem_image_of_mem _ hv))
  exact wb_mono ((hkb x le_rfl).trans (hbv x)) hv le_rfl

private theorem descend (hP : IsContinuousDCPO P) (hE : IsContinuousDCPO (E P)) {k : E P}
    (hk : WayBelow k idE) (x : ℕ → P) (hx : Antitone x) (p : P) (hp : ∀ n, p ≤ x n)
    (hgl : ∀ z, (∀ n, z ≤ x n) → z ≤ p) : ∃ n, k.val (x n) ≤ p := by
  classical
  obtain ⟨R, b, hR1, hR2, hb, hkb⟩ := ideal hP hE hk (x 0)
  have hT : ∀ n, IsScottContinuous fun z ↦ if z ≤ x n then p else x 0 := by
    intro n
    refine mkSC (fun a c hac ↦ ?_) fun D hD hdir s hs w hw ↦ ?_
    · by_cases hc : c ≤ x n
      · simp only [ite_eq_left hc, ite_eq_left (hac.trans hc), le_rfl]
      · simp only [ite_eq_right hc]
        split_ifs
        · exact hp 0
        · exact le_rfl
    · by_cases hsx : s ≤ x n
      · simp only [ite_eq_left hsx]
        obtain ⟨d, hd⟩ := hD
        have := hw d hd
        rwa [ite_eq_left ((hs.1 hd).trans hsx)] at this
      · simp only [ite_eq_right hsx]
        have : ∃ d ∈ D, ¬ d ≤ x n := by
          by_contra hc
          refine hsx (hs.2 fun d hd ↦ ?_)
          by_contra h
          exact hc ⟨d, hd, h⟩
        obtain ⟨d, hd, hdx⟩ := this
        have := hw d hd
        rwa [ite_eq_right hdx] at this
  let T : ℕ → E P := fun n ↦ ⟨_, hT n⟩
  have hmono : Monotone T := by
    intro m n hmn z
    change (if z ≤ x m then p else x 0) ≤ (if z ≤ x n then p else x 0)
    by_cases hn : z ≤ x n
    · rw [ite_eq_left hn, ite_eq_left (hn.trans (hx hmn))]
    · rw [ite_eq_right hn]
      split_ifs
      · exact hp 0
      · exact le_rfl
  obtain ⟨_, ⟨n, rfl⟩, hbn⟩ := wbE hE hb (range_nonempty T)
      (directedOn_range.2 hmono.directed_le) (by
    intro z w hw
    by_cases hz : ∀ n, z ≤ x n
    · rw [hR1 z (hz 0)]
      have := hw _ (mem_range_self (f := T) 0)
      change (if z ≤ x 0 then p else x 0) ≤ w at this
      rw [ite_eq_left (hz 0)] at this
      exact (hgl z hz).trans this
    · obtain ⟨n, hn⟩ := not_forall.1 hz
      have := hw _ (mem_range_self (f := T) n)
      change (if z ≤ x n then p else x 0) ≤ w at this
      rw [ite_eq_right hn] at this
      refine le_trans ?_ this
      by_cases hz0 : z ≤ x 0
      · rw [hR1 z hz0]
        exact hz0
      · rw [hR2 z hz0]
        exact le_rfl)
  refine ⟨n, (hkb _ (hx (Nat.zero_le n))).trans ((hbn (x n)).trans_eq ?_)⟩
  exact ite_eq_left le_rfl

/-- The Lawson topology. -/
@[instance_reducible]
private def lawson (P : Type) [PartialOrder P] : TopologicalSpace P :=
  generateFrom {U | IsScottOpen U ∨ ∃ d : P, U = (Ici d)ᶜ}

private theorem le_lawson (F : Filter P) (t : P)
    (h1 : ∀ U : Set P, IsScottOpen U → t ∈ U → U ∈ F)
    (h2 : ∀ d, ¬ d ≤ t → (Ici d)ᶜ ∈ F) : F ≤ @nhds P (lawson P) t := by
  rw [lawson, nhds_generateFrom]
  refine le_iInf₂ fun s hs ↦ le_principal_iff.2 ?_
  obtain ⟨hts, hs | ⟨d, rfl⟩⟩ := hs
  · exact h1 s hs hts
  · exact h2 d hts

/-- A point has a uniform local bound for `f` below the value of `H`. -/
private def Good [TopologicalSpace P] (H f : E P) (x : P) : Prop :=
  ∃ N : Set P, IsOpen N ∧ x ∈ N ∧ ∃ m, WayBelow m (H.val x) ∧ ∀ z ∈ N, f.val z ≤ m

/-- A point without a local bound for `f` lies above one without a local bound for `g`. -/
private theorem compactStep [TopologicalSpace P] [CompactSpace P] (hP : IsContinuousDCPO P)
    (hE : IsContinuousDCPO (E P)) (hopen : ∀ U : Set P, IsScottOpen U → IsOpen U)
    (hopen' : ∀ d : P, IsOpen (Ici d)ᶜ) {H f g : E P} (hH : WayBelow H idE) (hfg : WayBelow f g)
    (hgH : WayBelow g H) (x : P) (hbad : ¬ Good H f x) :
    ∃ y, y ≤ x ∧ ¬ WayBelow (H.val x) y ∧ ¬ Good H g y := by
  classical
  by_contra hcon
  have hgood : ∀ y, y ≤ x → ¬ WayBelow (H.val x) y → Good H g y := fun y h1 h2 ↦ by
    by_contra h
    exact hcon ⟨y, h1, h2, h⟩
  set U : Set P := {z | WayBelow (H.val x) z} with hUdef
  have hUs : IsScottOpen U := scott_up hP _
  have hxU : x ∈ U := app_wb hP hE hH x
  have hHle : ∀ z, H.val z ≤ z := wb_le hH
  have hgle : ∀ z, g.val z ≤ z := fun z ↦ (wb_le hgH z).trans (hHle z)
  set K : Set P := Iic x ∩ Uᶜ with hKdef
  have hIic : IsClosed (Iic x) := ⟨hopen _ (scott_not_le x)⟩
  have hK : IsCompact K := (hIic.inter (hopen U hUs).isClosed_compl).isCompact
  have hch : ∀ y : K, ∃ N : Set P, IsOpen N ∧ y.val ∈ N ∧
      ∃ m, WayBelow m (H.val y.val) ∧ ∀ z ∈ N, g.val z ≤ m := fun y ↦
      hgood y.val y.property.1 y.property.2
  choose N hNo hyN m hm hgm using hch
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover N hNo fun y hy ↦
    mem_iUnion.2 ⟨⟨y, hy⟩, hyN _⟩
  set O : Set P := ⋃ i ∈ t, N i with hOdef
  have hOo : IsOpen O := isOpen_biUnion fun i _ ↦ hNo i
  obtain ⟨u, hu, hub⟩ := finset_bound (hP.2 (H.val x)).1 (hP.2 (H.val x)).2.1
    (insert (g.val x) (t.image m)) (by
      intro a ha
      rcases Finset.mem_insert.1 ha with rfl | ha
      · exact app_wb hP hE hgH x
      · obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 ha
        exact wb_mono le_rfl (hm i) (H.property.1 i.property.1))
  have hgu : ∀ z ∈ O, g.val z ≤ u := by
    intro z hz
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hz
    exact (hgm i z hzi).trans
      (hub _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem m hi)))
  have hgxu : g.val x ≤ u := hub _ (Finset.mem_insert_self _ _)
  set 𝒞 : Set (Set P) := {C | IsScottOpen Cᶜ ∧ (∃ M : Set P, IsOpen M ∧ x ∈ M ∧ M ⊆ C) ∧
    C ⊆ O ∪ U} with h𝒞
  have huz : ∀ z ∈ U, u ≤ z := fun z hz ↦ (wb_le hu).trans (wb_le hz)
  have hTsc : ∀ C ∈ 𝒞, IsScottContinuous fun z ↦
      if z ∈ C then (if z ∈ U then u else g.val z) else z := by
    intro C hC
    have hlow : ∀ a b : P, a ≤ b → b ∈ C → a ∈ C := fun a b hab hb ↦ by
      by_contra ha
      exact hC.1.1 a ha b hab hb
    refine mkSC (fun a b hab ↦ ?_) fun D hD hdir s hs w hw ↦ ?_
    · by_cases hb : b ∈ C
      · have ha := hlow a b hab hb
        simp only [ite_eq_left ha, ite_eq_left hb]
        by_cases haU : a ∈ U
        · rw [ite_eq_left haU, ite_eq_left (show b ∈ U from hUs.1 a haU b hab)]
        · rw [ite_eq_right haU]
          split_ifs
          · exact hgu a ((hC.2.2 ha).resolve_right haU)
          · exact g.property.1 hab
      · simp only [ite_eq_right hb]
        split_ifs with ha haU
        · exact (huz a haU).trans hab
        · exact (hgle a).trans hab
        · exact hab
    · by_cases hsC : s ∈ C
      · have hDC : ∀ d ∈ D, d ∈ C := fun d hd ↦ hlow d s (hs.1 hd) hsC
        simp only [ite_eq_left hsC]
        by_cases hsU : s ∈ U
        · rw [ite_eq_left hsU]
          obtain ⟨d, hd, hdU⟩ := hUs.2 D hD hdir s hs hsU
          have := hw d hd
          rwa [ite_eq_left (hDC d hd), ite_eq_left hdU] at this
        · rw [ite_eq_right hsU]
          refine (g.property.2 D hD hdir s hs).2 ?_
          rintro _ ⟨d, hd, rfl⟩
          have hdU : d ∉ U := fun h ↦ hsU (hUs.1 d h s (hs.1 hd))
          have := hw d hd
          rwa [ite_eq_left (hDC d hd), ite_eq_right hdU] at this
      · simp only [ite_eq_right hsC]
        obtain ⟨d, hd, hdC⟩ := hC.1.2 D hD hdir s hs hsC
        refine hs.2 fun c hcD ↦ ?_
        obtain ⟨e, he, hce, hde⟩ := hdir c hcD d hd
        have heC : e ∉ C := fun h ↦ hdC (hlow d e hde h)
        have := hw e he
        rw [ite_eq_right heC] at this
        exact hce.trans this
  have hbase : ∃ C ∈ 𝒞, True := by
    have hW : IsCompact (O ∪ U)ᶜ := (hOo.union (hopen U hUs)).isClosed_compl.isCompact
    obtain ⟨t', ht'⟩ := hW.elim_finite_subcover
      (fun a : {a : P // ¬ a ≤ x} ↦ {z | WayBelow a.val z})
      (fun a ↦ hopen _ (scott_up hP _)) (by
        intro z hz
        have hzx : ¬ z ≤ x := by
          intro hzx
          refine hz ?_
          by_cases hzU : z ∈ U
          · exact Or.inr hzU
          · exact Or.inl (ht ⟨hzx, hzU⟩)
        have : ∃ a, WayBelow a z ∧ ¬ a ≤ x := by
          by_contra h
          refine hzx (wb_le_of hP fun a ha ↦ ?_)
          by_contra hax
          exact h ⟨a, ha, hax⟩
        obtain ⟨a, ha, hax⟩ := this
        exact mem_iUnion.2 ⟨⟨a, hax⟩, ha⟩)
    refine ⟨(⋃ a ∈ (t' : Set {a : P // ¬ a ≤ x}), {z | WayBelow a.val z})ᶜ, ⟨?_, ?_, ?_⟩,
      trivial⟩
    · rw [compl_compl]
      exact scott_union _ _ fun a _ ↦ scott_up hP _
    · refine ⟨⋂ a ∈ t', (Ici a.val)ᶜ, isOpen_biInter_finset fun a _ ↦ hopen' _,
        mem_iInter₂.2 fun a _ ↦ a.property, fun z hz hzm ↦ ?_⟩
      obtain ⟨a, ha, haz⟩ := mem_iUnion₂.1 hzm
      exact mem_iInter₂.1 hz a ha (wb_le haz)
    · intro z hz
      by_contra h
      exact hz (ht' h)
  have hinter : ∀ C₁ ∈ 𝒞, ∀ C₂ ∈ 𝒞, C₁ ∩ C₂ ∈ 𝒞 := by
    intro C₁ h₁ C₂ h₂
    refine ⟨?_, ?_, inter_subset_left.trans h₁.2.2⟩
    · rw [compl_inter]
      exact scott_union2 h₁.1 h₂.1
    · obtain ⟨M₁, ho₁, hx₁, hs₁⟩ := h₁.2.1
      obtain ⟨M₂, ho₂, hx₂, hs₂⟩ := h₂.2.1
      exact ⟨M₁ ∩ M₂, ho₁.inter ho₂, ⟨hx₁, hx₂⟩, inter_subset_inter hs₁ hs₂⟩
  let 𝒯 : Set (E P) := {h | ∃ C ∈ 𝒞, ∀ z,
    h.val z = if z ∈ C then (if z ∈ U then u else g.val z) else z}
  have hmk : ∀ C ∈ 𝒞, ∃ h ∈ 𝒯, ∀ z,
      h.val z = if z ∈ C then (if z ∈ U then u else g.val z) else z :=
    fun C hC ↦ ⟨⟨_, hTsc C hC⟩, ⟨C, hC, fun _ ↦ rfl⟩, fun _ ↦ rfl⟩
  have hTle : ∀ z, (if z ∈ U then u else g.val z) ≤ z := by
    intro z
    split_ifs with h
    · exact huz z h
    · exact hgle z
  have h𝒯ne : 𝒯.Nonempty := by
    obtain ⟨C, hC, _⟩ := hbase
    obtain ⟨h, hh, _⟩ := hmk C hC
    exact ⟨h, hh⟩
  have h𝒯dir : DirectedOn (· ≤ ·) 𝒯 := by
    rintro h₁ ⟨C₁, hC₁, e₁⟩ h₂ ⟨C₂, hC₂, e₂⟩
    obtain ⟨h, hh, e⟩ := hmk _ (hinter C₁ hC₁ C₂ hC₂)
    have key : ∀ C C' : Set P, C' ⊆ C → ∀ z,
        (if z ∈ C then (if z ∈ U then u else g.val z) else z) ≤
          (if z ∈ C' then (if z ∈ U then u else g.val z) else z) := by
      intro C C' hsub z
      by_cases h' : z ∈ C'
      · rw [ite_eq_left h', ite_eq_left (hsub h')]
      · rw [ite_eq_right h']
        by_cases hz : z ∈ C
        · rw [ite_eq_left hz]
          exact hTle z
        · rw [ite_eq_right hz]
    refine ⟨h, hh, fun z ↦ ?_, fun z ↦ ?_⟩
    · rw [e₁, e]
      exact key _ _ inter_subset_left z
    · rw [e₂, e]
      exact key _ _ inter_subset_right z
  obtain ⟨h, ⟨C, hC, eh⟩, hfh⟩ := wbE hE hfg h𝒯ne h𝒯dir (by
    intro z w hw
    by_cases hzx : z ≤ x
    · obtain ⟨C, hC, _⟩ := hbase
      obtain ⟨h, hh, e⟩ := hmk C hC
      have hzC : z ∈ C := by
        obtain ⟨M, _, hxM, hMC⟩ := hC.2.1
        by_contra hz
        exact hC.1.1 z hz x hzx (hMC hxM)
      have h1 := hw h hh
      rw [e, ite_eq_left hzC] at h1
      refine le_trans ?_ h1
      split_ifs
      · exact (g.property.1 hzx).trans hgxu
      · exact le_rfl
    · have : ∃ a, WayBelow a z ∧ ¬ a ≤ x := by
        by_contra h
        refine hzx (wb_le_of hP fun a ha ↦ ?_)
        by_contra hax
        exact h ⟨a, ha, hax⟩
      obtain ⟨a, ha, hax⟩ := this
      obtain ⟨C, hC, _⟩ := hbase
      have hC' : C ∩ {z | WayBelow a z}ᶜ ∈ 𝒞 := by
        refine ⟨?_, ?_, inter_subset_left.trans hC.2.2⟩
        · rw [compl_inter, compl_compl]
          exact scott_union2 hC.1 (scott_up hP a)
        · obtain ⟨M, ho, hxM, hMC⟩ := hC.2.1
          exact ⟨M ∩ (Ici a)ᶜ, ho.inter (hopen' a), ⟨hxM, hax⟩,
            fun y hy ↦ ⟨hMC hy.1, fun hay ↦ hy.2 (wb_le hay)⟩⟩
      obtain ⟨h, hh, e⟩ := hmk _ hC'
      have h1 := hw h hh
      rw [e, ite_eq_right (show z ∉ C ∩ {z | WayBelow a z}ᶜ from fun h ↦ h.2 ha)] at h1
      exact (hgle z).trans h1)
  obtain ⟨M, hMo, hxM, hMC⟩ := hC.2.1
  refine hbad ⟨M ∩ U, hMo.inter (hopen U hUs), ⟨hxM, hxU⟩, u, hu, fun z hz ↦ ?_⟩
  have := hfh z
  rwa [eh, ite_eq_left (hMC hz.1), ite_eq_left hz.2] at this

/-- In the Lawson compact case the identity is approximated by finitely separated maps. -/
private theorem compactCase (hP : IsContinuousDCPO P) (hbot : ∃ bot : P, ∀ x : P, bot ≤ x)
    (hE : IsContinuousDCPO (E P))
    (hc : ∀ F : Ultrafilter P, ∃ t, (F : Filter P) ≤ @nhds P (lawson P) t) :
    IsFinitelySeparatedDCPO P := by
  classical
  let _ : TopologicalSpace P := lawson P
  have : CompactSpace P := ⟨isCompact_iff_ultrafilter_le_nhds'.2 fun F _ ↦ by
    obtain ⟨t, ht⟩ := hc F
    exact ⟨t, mem_univ t, ht⟩⟩
  have hopen : ∀ U : Set P, IsScottOpen U → IsOpen U := fun U hU ↦
    isOpen_generateFrom_of_mem (Or.inl hU)
  have hopen' : ∀ d : P, IsOpen (Ici d)ᶜ := fun d ↦
    isOpen_generateFrom_of_mem (Or.inr ⟨d, rfl⟩)
  have allgood : ∀ H f : E P, WayBelow H idE → WayBelow f H → ∀ x, Good H f x := by
    intro H f hH hf x
    by_contra hbad
    let S := {s : E P × P // WayBelow s.1 H ∧ ¬ Good H s.1 s.2}
    have hstep : ∀ s : S, ∃ s' : S, s'.val.2 ≤ s.val.2 ∧ ¬ WayBelow (H.val s.val.2) s'.val.2 := by
      intro s
      obtain ⟨g, hfg, hgH⟩ := wb_interp hE s.property.1
      obtain ⟨y, h1, h2, h3⟩ := compactStep hP hE hopen hopen' hH hfg hgH s.val.2 s.property.2
      exact ⟨⟨(g, y), hgH, h3⟩, h1, h2⟩
    choose next hnext using hstep
    let seq : ℕ → S := fun n ↦ Nat.rec ⟨(f, x), hf, hbad⟩ (fun _ s ↦ next s) n
    set y : ℕ → P := fun n ↦ (seq n).val.2 with hy
    have hanti : Antitone y := antitone_nat_of_succ_le fun n ↦ (hnext (seq n)).1
    obtain ⟨t, ht⟩ := hc (Ultrafilter.of (map y atTop))
    have hF : (Ultrafilter.of (map y atTop) : Filter P) ≤ map y atTop := Ultrafilter.of_le _
    have htail : ∀ n, y '' Ici n ∈ (Ultrafilter.of (map y atTop) : Filter P) := fun n ↦
      hF (image_mem_map (Ici_mem_atTop n))
    have htle : ∀ n, t ≤ y n := by
      intro n
      by_contra h
      have h1 : {z | ¬ z ≤ y n} ∈ (Ultrafilter.of (map y atTop) : Filter P) :=
        ht ((hopen _ (scott_not_le _)).mem_nhds h)
      obtain ⟨z, hz, ⟨m, hm, rfl⟩⟩ :=
        (Ultrafilter.of (map y atTop)).nonempty_of_mem (inter_mem h1 (htail n))
      exact hz (hanti hm)
    have hglb : ∀ z, (∀ n, z ≤ y n) → z ≤ t := by
      intro z hz
      by_contra h
      have h1 : (Ici z)ᶜ ∈ (Ultrafilter.of (map y atTop) : Filter P) :=
        ht ((hopen' z).mem_nhds h)
      obtain ⟨w, hw, ⟨m, _, rfl⟩⟩ :=
        (Ultrafilter.of (map y atTop)).nonempty_of_mem (inter_mem h1 (htail 0))
      exact hw (hz m)
    obtain ⟨k, hHk, hk⟩ := wb_interp hE hH
    obtain ⟨n, hn⟩ := descend hP hE hk y hanti t htle hglb
    exact (hnext (seq n)).2 (wb_mono le_rfl (app_wb hP hE hHk (y n)) (hn.trans (htle (n + 1))))
  have hsep : ∀ f : E P, WayBelow f idE → ∃ M : Finset P, ∀ x, ∃ m ∈ M, f.val x ≤ m ∧ m ≤ x := by
    intro f hf
    obtain ⟨H, hfH, hH⟩ := wb_interp hE hf
    have hloc : ∀ x : P, ∃ N : Set P, IsOpen N ∧ x ∈ N ∧ ∃ m, ∀ z ∈ N, f.val z ≤ m ∧ m ≤ z := by
      intro x
      obtain ⟨N, hNo, hxN, m, hm, hfm⟩ := allgood H f hH hfH x
      refine ⟨N ∩ {z | WayBelow m z}, hNo.inter (hopen _ (scott_up hP m)),
        ⟨hxN, wb_mono le_rfl hm (wb_le hH x)⟩, m, fun z hz ↦ ⟨hfm z hz.1, wb_le hz.2⟩⟩
    choose N hNo hxN m hm using hloc
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover N hNo fun x _ ↦
      mem_iUnion.2 ⟨x, hxN x⟩
    refine ⟨t.image m, fun x ↦ ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact ⟨m i, Finset.mem_image_of_mem m hi, hm i x hxi⟩
  refine ⟨hP.1, hbot, Subtype.val '' {f : E P | WayBelow f idE}, (hE.2 idE).1.image _,
    ?_, ?_, fun x ↦ ⟨?_, fun w hw ↦ ?_⟩⟩
  · rintro _ ⟨f, hf, rfl⟩
    exact ⟨f.property, hsep f hf⟩
  · rintro _ ⟨f, hf, rfl⟩ _ ⟨g, hg, rfl⟩
    obtain ⟨h, hh, h1, h2⟩ := wb_common hE hf hg
    exact ⟨h.val, mem_image_of_mem _ hh, fun x ↦ ⟨h1 x, h2 x⟩⟩
  · rintro _ ⟨_, ⟨f, hf, rfl⟩, rfl⟩
    exact wb_le hf x
  · exact ptwise hP (hE.2 idE).1 (hE.2 idE).2.1 (hE.2 idE).2.2 x w fun f hf ↦
      hw ⟨f.val, mem_image_of_mem _ hf, rfl⟩

/-- A directed set contains an element with the same membership as its supremum in three given
Scott-open sets. -/
private theorem sameMem {U V : Set P} (hUs : IsScottOpen U) (hVs : IsScottOpen V) (D : Set P)
    (hD : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D) (s : P) (hs : IsLUB D s) (O : Set P)
    (hO : IsScottOpen O) :
    ∃ e ∈ D, (e ∈ U ↔ s ∈ U) ∧ (e ∈ V ↔ s ∈ V) ∧ (e ∈ O ↔ s ∈ O) := by
  have one : ∀ O : Set P, IsScottOpen O → ∃ d ∈ D, ∀ e ∈ D, d ≤ e → (e ∈ O ↔ s ∈ O) := by
    intro O hO
    by_cases hsO : s ∈ O
    · obtain ⟨d, hd, hdO⟩ := hO.right D hD hdir s hs hsO
      exact ⟨d, hd, fun e _ hde ↦ iff_of_true (hO.left d hdO e hde) hsO⟩
    · obtain ⟨d, hd⟩ := hD
      exact ⟨d, hd, fun e he _ ↦ iff_of_false (fun h ↦ hsO (hO.left e h s (hs.left he))) hsO⟩
  obtain ⟨d₁, hd₁, k₁⟩ := one U hUs
  obtain ⟨d₂, hd₂, k₂⟩ := one V hVs
  obtain ⟨d₃, hd₃, k₃⟩ := one O hO
  obtain ⟨f, hf, h1, h2⟩ := hdir d₁ hd₁ d₂ hd₂
  obtain ⟨e, he, h3, h4⟩ := hdir f hf d₃ hd₃
  exact ⟨e, he, k₁ e he (h1.trans h3), k₂ e he (h2.trans h3), k₃ e he h4⟩

/-- A monotone map attaining its value at every directed supremum is Scott continuous. -/
private theorem scOfExists (f : P → P) (hm : Monotone f) (h : ∀ D : Set P, D.Nonempty →
    DirectedOn (· ≤ ·) D → ∀ s, IsLUB D s → ∃ e ∈ D, f s ≤ f e) : IsScottContinuous f := by
  refine mkSC hm fun D hD hdir s hs w hw ↦ ?_
  obtain ⟨e, he, hse⟩ := h D hD hdir s hs
  exact hse.trans (hw e he)

/-- Bounds on pairs of upper bounds make every principal ideal a complete lattice. -/
private theorem idealsComplete (hP : IsContinuousDCPO P) {bot : P} (hbot : ∀ x : P, bot ≤ x)
    (key : ∀ r p q p₀ q₀ : P, p ≤ r → q ≤ r → WayBelow p₀ p → WayBelow q₀ q →
      ∀ e₁ e₂ : P, e₁ ≤ r → p ≤ e₁ → q ≤ e₁ → e₂ ≤ r → p ≤ e₂ → q ≤ e₂ →
      (∃ w, p₀ ≤ w ∧ q₀ ≤ w ∧ w ≤ e₁ ∧ w ≤ e₂) ∧
      ((∀ d₁ d₂ : P, d₁ ≤ r → p ≤ d₁ → q ≤ d₁ → d₂ ≤ r → p ≤ d₂ → q ≤ d₂ →
          ∃ m, m ≤ d₁ ∧ m ≤ d₂ ∧ p ≤ m ∧ q ≤ m) →
        ∃ w, p₀ ≤ w ∧ q₀ ≤ w ∧ ∀ e, e ≤ r → p ≤ e → q ≤ e → w ≤ e)) : IsContinuousLDomain P := by
  refine ⟨hP, fun r Bs hBs ↦ ?_⟩
  have join : ∀ L : Set P, bot ∈ L → (∀ l ∈ L, l ≤ r) →
      (∀ p ∈ L, ∀ q ∈ L, ∀ p₀ q₀, WayBelow p₀ p → WayBelow q₀ q →
        ∃ w ∈ L, p₀ ≤ w ∧ q₀ ≤ w) →
      ∃ s, IsLUB L s := by
    intro L hbL _ hL
    set L' : Set P := {v | ∃ l ∈ L, WayBelow v l} with hL'
    have hne : L'.Nonempty := ⟨bot, bot, hbL, wb_bot hbot bot⟩
    have hdir : DirectedOn (· ≤ ·) L' := by
      rintro u ⟨p, hp, hu⟩ v ⟨q, hq, hv⟩
      obtain ⟨p₀, hu₀, hp₀⟩ := wb_interp hP hu
      obtain ⟨q₀, hv₀, hq₀⟩ := wb_interp hP hv
      obtain ⟨w, hw, h1, h2⟩ := hL p hp q hq p₀ q₀ hp₀ hq₀
      obtain ⟨t, ht, h3, h4⟩ := wb_common hP (wb_mono le_rfl hu₀ h1) (wb_mono le_rfl hv₀ h2)
      exact ⟨t, ⟨w, hw, ht⟩, h3, h4⟩
    obtain ⟨s, hs⟩ := hP.1 L' hne hdir
    refine ⟨s, fun l hl ↦ wb_le_of hP fun v hv ↦ hs.1 ⟨l, hl, hv⟩, fun t ht ↦ hs.2 ?_⟩
    rintro v ⟨l, hl, hv⟩
    exact (wb_le hv).trans (ht hl)
  have meets : ∀ d₁ d₂ : P, d₁ ≤ r → d₂ ≤ r →
      ∃ m, m ≤ d₁ ∧ m ≤ d₂ ∧ ∀ l, l ≤ d₁ → l ≤ d₂ → l ≤ m := by
    intro d₁ d₂ h₁ h₂
    obtain ⟨s, hs⟩ := join {l | l ≤ d₁ ∧ l ≤ d₂} ⟨hbot _, hbot _⟩ (fun l hl ↦ hl.1.trans h₁) (by
      intro p hp q hq p₀ q₀ hp₀ hq₀
      obtain ⟨w, w1, w2, w3, w4⟩ := (key r p q p₀ q₀ (hp.1.trans h₁) (hq.1.trans h₁) hp₀ hq₀
        d₁ d₂ h₁ hp.1 hq.1 h₂ hp.2 hq.2).1
      exact ⟨w, ⟨w3, w4⟩, w1, w2⟩)
    exact ⟨s, hs.2 fun l hl ↦ hl.1, hs.2 fun l hl ↦ hl.2, fun l h1 h2 ↦ hs.1 ⟨h1, h2⟩⟩
  obtain ⟨s, hs⟩ := join {l | l ≤ r ∧ ∀ u, u ≤ r → (∀ a ∈ Bs, a ≤ u) → l ≤ u}
    ⟨hbot _, fun u _ _ ↦ hbot u⟩ (fun l hl ↦ hl.1) (by
      intro p hp q hq p₀ q₀ hp₀ hq₀
      obtain ⟨w, w1, w2, w3⟩ := (key r p q p₀ q₀ hp.1 hq.1 hp₀ hq₀ r r le_rfl hp.1 hq.1
        le_rfl hp.1 hq.1).2 (by
          intro d₁ d₂ h1 h2 h3 h4 h5 h6
          obtain ⟨m, m1, m2, m3⟩ := meets d₁ d₂ h1 h4
          exact ⟨m, m1, m2, m3 p h2 h5, m3 q h3 h6⟩)
      exact ⟨w, ⟨w3 r le_rfl hp.1 hq.1,
        fun u hu hub ↦ w3 u hu (hp.2 u hu hub) (hq.2 u hu hub)⟩, w1, w2⟩)
  refine ⟨s, hs.2 fun l hl ↦ hl.1, fun a ha ↦ hs.1 ⟨hBs a ha, fun u _ hub ↦ hub a ha⟩,
    fun u hu hub ↦ hs.2 fun l hl ↦ hl.2 u hu hub⟩

open Classical in
/-- Changing a map on the part of an intersection outside a Scott-open set keeps continuity. -/
private theorem modSC {U V W : Set P} (hUs : IsScottOpen U) (hVs : IsScottOpen V)
    (hW : IsScottOpen W) {T v : P → P} {r p q : P} (hTm : Monotone T)
    (hTbot : ∀ z, ¬ (z ∈ U ∧ z ∈ V) → ∀ m, p ≤ m → q ≤ m → T z ≤ m)
    (hTin : ∀ z, z ∈ U → z ∈ V → T z = r)
    (hTsame : ∀ s e, (e ∈ U ↔ s ∈ U) → (e ∈ V ↔ s ∈ V) → T s = T e)
    (hv : ∀ z, z ∈ U → z ∈ V → z ∉ W → v z ≤ r ∧ p ≤ v z ∧ q ≤ v z)
    (hvm : ∀ x y, x ≤ y → x ∈ U → x ∈ V → y ∉ W → v x ≤ v y)
    (hvc : ∀ (D : Set P), D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s, IsLUB D s →
      s ∈ U → s ∈ V → ∃ O : Set P, IsScottOpen O ∧ s ∈ O ∧
        ∀ e ∈ D, e ∈ U → e ∈ V → e ∈ O → v s ≤ v e) :
    IsScottContinuous fun z ↦ if z ∈ U ∧ z ∈ V ∧ z ∉ W then v z else T z := by
  refine scOfExists _ (fun x y hxy ↦ ?_) fun D hD hdir s hs ↦ ?_
  · have h1 : x ∈ U → y ∈ U := fun h ↦ hUs.1 x h y hxy
    have h2 : x ∈ V → y ∈ V := fun h ↦ hVs.1 x h y hxy
    have h3 : x ∈ W → y ∈ W := fun h ↦ hW.1 x h y hxy
    by_cases hy : y ∈ U ∧ y ∈ V ∧ y ∉ W
    · simp only [ite_eq_left hy]
      by_cases hx : x ∈ U ∧ x ∈ V
      · rw [ite_eq_left ⟨hx.1, hx.2, fun h ↦ hy.2.2 (h3 h)⟩]
        exact hvm x y hxy hx.1 hx.2 hy.2.2
      · rw [ite_eq_right (fun h ↦ hx ⟨h.1, h.2.1⟩)]
        obtain ⟨_, hpv, hqv⟩ := hv y hy.1 hy.2.1 hy.2.2
        exact hTbot x hx _ hpv hqv
    · simp only [ite_eq_right hy]
      split_ifs with hx
      · have hyU := h1 hx.1
        have hyV := h2 hx.2.1
        rw [hTin y hyU hyV]
        exact (hv x hx.1 hx.2.1 hx.2.2).1
      · exact hTm hxy
  · by_cases hsm : s ∈ U ∧ s ∈ V ∧ s ∉ W
    · obtain ⟨O, hO, hsO, hk⟩ := hvc D hD hdir s hs hsm.1 hsm.2.1
      obtain ⟨e, he, k1, k2, k3⟩ := sameMem hUs hVs D hD hdir s hs O hO
      have heW : e ∉ W := fun h ↦ hsm.2.2 (hW.1 e h s (hs.1 he))
      refine ⟨e, he, ?_⟩
      rw [ite_eq_left hsm, ite_eq_left ⟨k1.2 hsm.1, k2.2 hsm.2.1, heW⟩]
      exact hk e he (k1.2 hsm.1) (k2.2 hsm.2.1) (k3.2 hsO)
    · obtain ⟨e, he, k1, k2, k3⟩ := sameMem hUs hVs D hD hdir s hs W hW
      refine ⟨e, he, le_of_eq ?_⟩
      have hT' : T s = T e := hTsame s e k1 k2
      rw [ite_eq_right hsm, ite_eq_right (by rwa [k1, k2, k3]), hT']

/-- Two Scott-open sets whose intersection has no compactness force every principal ideal to be a
complete lattice. -/
private theorem principal (hP : IsContinuousDCPO P) {bot : P} (hbot : ∀ x : P, bot ≤ x)
    (hE : IsContinuousDCPO (E P)) (U V : Set P) (hUs : IsScottOpen U) (hVs : IsScottOpen V)
    (W : ℕ → Set P) (hWs : ∀ n, IsScottOpen (W n)) (hWm : Monotone W)
    (hUVW : ∀ z, z ∈ U → z ∈ V → ∃ n, z ∈ W n) (a b : P) (haU : a ∈ U) (hbV : b ∈ V)
    (hpick₀ : ∀ n, ∃ z, a ≤ z ∧ b ≤ z ∧ z ∈ U ∧ z ∈ V ∧ z ∉ W n) :
    IsContinuousLDomain P := by
  classical
  set S : Set P := {z | a ≤ z ∧ b ≤ z ∧ z ∈ U ∧ z ∈ V} with hS
  have hSUV : ∀ z ∈ S, z ∈ U ∧ z ∈ V := fun z hz ↦ hz.2.2
  have hpick : ∀ n, ∃ z ∈ S, z ∉ W n := by
    intro n
    obtain ⟨z, h1, h2, h3, h4, h5⟩ := hpick₀ n
    exact ⟨z, ⟨h1, h2, h3, h4⟩, h5⟩
  -- the key property of principal ideals
  have key : ∀ r p q p₀ q₀ : P, p ≤ r → q ≤ r → WayBelow p₀ p → WayBelow q₀ q →
      ∀ e₁ e₂ : P, e₁ ≤ r → p ≤ e₁ → q ≤ e₁ → e₂ ≤ r → p ≤ e₂ → q ≤ e₂ →
      (∃ w, p₀ ≤ w ∧ q₀ ≤ w ∧ w ≤ e₁ ∧ w ≤ e₂) ∧
      ((∀ d₁ d₂ : P, d₁ ≤ r → p ≤ d₁ → q ≤ d₁ → d₂ ≤ r → p ≤ d₂ → q ≤ d₂ →
          ∃ m, m ≤ d₁ ∧ m ≤ d₂ ∧ p ≤ m ∧ q ≤ m) →
        ∃ w, p₀ ≤ w ∧ q₀ ≤ w ∧ ∀ e, e ≤ r → p ≤ e → q ≤ e → w ≤ e) := by
    intro r p q p₀ q₀ hpr hqr hp₀ hq₀ e₁ e₂ he₁r hpe₁ hqe₁ he₂r hpe₂ hqe₂
    set T : P → P := fun z ↦ if z ∈ U then (if z ∈ V then r else p)
      else (if z ∈ V then q else bot) with hT
    have hTbot : ∀ z, ¬ (z ∈ U ∧ z ∈ V) → ∀ m, p ≤ m → q ≤ m → T z ≤ m := by
      intro z hz m hpm hqm
      simp only [hT]
      split_ifs with h1 h2 h3
      · exact (hz ⟨h1, h2⟩).elim
      · exact hpm
      · exact hqm
      · exact hbot m
    have hTin : ∀ z, z ∈ U → z ∈ V → T z = r := fun z h1 h2 ↦ by
      simp only [hT, ite_eq_left h1, ite_eq_left h2]
    have hTr : ∀ z, T z ≤ r := by
      intro z
      simp only [hT]
      split_ifs
      exacts [le_rfl, hpr, hqr, hbot r]
    have hTm : Monotone T := by
      intro x y hxy
      have h1 : x ∈ U → y ∈ U := fun h ↦ hUs.1 x h y hxy
      have h2 : x ∈ V → y ∈ V := fun h ↦ hVs.1 x h y hxy
      by_cases hy : y ∈ U ∧ y ∈ V
      · rw [hTin y hy.1 hy.2]
        exact hTr x
      by_cases hxU : x ∈ U
      · have hyV : y ∉ V := fun h ↦ hy ⟨h1 hxU, h⟩
        have hxV : x ∉ V := fun h ↦ hyV (h2 h)
        simp only [hT, ite_eq_left hxU, ite_eq_left (h1 hxU), ite_eq_right hxV,
          ite_eq_right hyV, le_rfl]
      by_cases hxV : x ∈ V
      · have hyU : y ∉ U := fun h ↦ hy ⟨h, h2 hxV⟩
        simp only [hT, ite_eq_right hxU, ite_eq_right hyU, ite_eq_left hxV,
          ite_eq_left (h2 hxV), le_rfl]
      simp only [hT, ite_eq_right hxU, ite_eq_right hxV]
      exact hbot _
    -- the modifications of `T` on the intersection
    have mod : ∀ (N : ℕ) (v : P → P),
        (∀ z, z ∈ U → z ∈ V → z ∉ W N → v z ≤ r ∧ p ≤ v z ∧ q ≤ v z) →
        (∀ x y, x ≤ y → x ∈ U → x ∈ V → y ∉ W N → v x ≤ v y) →
        (∀ (D : Set P), D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s, IsLUB D s →
          s ∈ U → s ∈ V → ∃ O : Set P, IsScottOpen O ∧ s ∈ O ∧
            ∀ e ∈ D, e ∈ U → e ∈ V → e ∈ O → v s ≤ v e) →
        IsScottContinuous fun z ↦ if z ∈ U ∧ z ∈ V ∧ z ∉ W N then v z else T z :=
      fun N v hv hvm hvc ↦ modSC hUs hVs (hWs N) hTm hTbot hTin
        (fun s e k1 k2 ↦ by simp only [hT, k1, k2]) hv hvm hvc
    have hTsc : IsScottContinuous T := by
      refine scOfExists _ hTm fun D hD hdir s hs ↦ ?_
      obtain ⟨e, he, k1, k2, _⟩ := sameMem hUs hVs D hD hdir s hs U hUs
      exact ⟨e, he, le_of_eq (by simp only [hT, k1, k2])⟩
    let TE : E P := ⟨T, hTsc⟩
    have happ : ∀ x y₀ y : P, WayBelow y₀ y → y ≤ T x →
        ∃ h : E P, WayBelow h TE ∧ y₀ ≤ h.val x := by
      intro x y₀ y hy hyT
      have hnd : ((fun h : E P ↦ h.val x) '' {h | WayBelow h TE}).Nonempty := (hE.2 TE).1.image _
      have hdd : DirectedOn (· ≤ ·) ((fun h : E P ↦ h.val x) '' {h | WayBelow h TE}) := by
        rintro _ ⟨f, hf, rfl⟩ _ ⟨g, hg, rfl⟩
        obtain ⟨h, hh, h1, h2⟩ := wb_common hE hf hg
        exact ⟨h.val x, mem_image_of_mem _ hh, h1 x, h2 x⟩
      have hlub : IsLUB ((fun h : E P ↦ h.val x) '' {h | WayBelow h TE}) (T x) := by
        constructor
        · rintro _ ⟨f, hf, rfl⟩
          exact wb_le hf x
        · intro w hw
          exact ptwise hP (hE.2 TE).1 (hE.2 TE).2.1 (hE.2 TE).2.2 x w fun f hf ↦
            hw (mem_image_of_mem (fun h : E P ↦ h.val x) hf)
      obtain ⟨_, ⟨h, hh, rfl⟩, hle⟩ := hy _ hnd hdd _ hlub hyT
      exact ⟨h, hh, hle⟩
    have hpT : p ≤ T a := by
      simp only [hT, ite_eq_left haU]
      split_ifs
      exacts [hpr, le_rfl]
    have hqT : q ≤ T b := by
      simp only [hT, ite_eq_left hbV]
      split_ifs
      exacts [hqr, le_rfl]
    obtain ⟨h₁, hh₁, hp₁⟩ := happ a p₀ p hp₀ hpT
    obtain ⟨h₂, hh₂, hq₂⟩ := happ b q₀ q hq₀ hqT
    obtain ⟨h, hh, h1h, h2h⟩ := wb_common hE hh₁ hh₂
    have hSp : ∀ z ∈ S, p₀ ≤ h.val z ∧ q₀ ≤ h.val z := fun z hz ↦
      ⟨hp₁.trans ((h1h a).trans (h.property.1 hz.1)),
        hq₂.trans ((h2h b).trans (h.property.1 hz.2.1))⟩
    -- the modifications increase to `T`
    have approx : ∀ v : ℕ → P → P,
        (∀ z, z ∈ U → z ∈ V → ∀ N, z ∉ W N → v N z ≤ r) →
        (∀ N z, z ∈ U → z ∈ V → z ∉ W (N + 1) → v N z ≤ v (N + 1) z) →
        ∀ hs : ∀ N, IsScottContinuous fun z ↦
          if z ∈ U ∧ z ∈ V ∧ z ∉ W N then v N z else T z,
        ∃ N, ∀ z, z ∈ U → z ∈ V → z ∉ W N → h.val z ≤ v N z := by
      intro v hvr hvm hs
      let G : ℕ → E P := fun N ↦ ⟨_, hs N⟩
      have hGm : Monotone G := by
        refine monotone_nat_of_le_succ fun N z ↦ ?_
        change (if z ∈ U ∧ z ∈ V ∧ z ∉ W N then v N z else T z) ≤
          (if z ∈ U ∧ z ∈ V ∧ z ∉ W (N + 1) then v (N + 1) z else T z)
        by_cases h1 : z ∈ U ∧ z ∈ V ∧ z ∉ W (N + 1)
        · rw [ite_eq_left h1, ite_eq_left ⟨h1.1, h1.2.1, fun h ↦ h1.2.2 (hWm (Nat.le_succ N) h)⟩]
          exact hvm N z h1.1 h1.2.1 h1.2.2
        · rw [ite_eq_right h1]
          split_ifs with h2
          · simp only [hT, ite_eq_left h2.1, ite_eq_left h2.2.1]
            exact hvr z h2.1 h2.2.1 N h2.2.2
          · exact le_rfl
      obtain ⟨_, ⟨N, rfl⟩, hN⟩ := wbE hE hh (range_nonempty G)
          (directedOn_range.2 hGm.directed_le) (by
        intro z w hw
        change T z ≤ w
        by_cases h1 : z ∈ U ∧ z ∈ V
        · obtain ⟨n, hn⟩ := hUVW z h1.1 h1.2
          have := hw _ (mem_range_self (f := G) n)
          change (if z ∈ U ∧ z ∈ V ∧ z ∉ W n then v n z else T z) ≤ w at this
          rwa [ite_eq_right (fun h ↦ h.2.2 hn)] at this
        · have := hw _ (mem_range_self (f := G) 0)
          change (if z ∈ U ∧ z ∈ V ∧ z ∉ W 0 then v 0 z else T z) ≤ w at this
          rwa [ite_eq_right (fun h ↦ h1 ⟨h.1, h.2.1⟩)] at this)
      refine ⟨N, fun z h1 h2 h3 ↦ (hN z).trans_eq ?_⟩
      exact ite_eq_left ⟨h1, h2, h3⟩
    have bound : ∀ d, d ≤ r → p ≤ d → q ≤ d → ∃ N, ∀ z, z ∈ U → z ∈ V → z ∉ W N → h.val z ≤ d := by
      intro d hdr hpd hqd
      refine approx (fun _ _ ↦ d) (fun _ _ _ _ _ ↦ hdr) (fun _ _ _ _ _ ↦ le_rfl) fun N ↦ ?_
      refine mod N (fun _ ↦ d) (fun _ _ _ _ ↦ ⟨hdr, hpd, hqd⟩) (fun _ _ _ _ _ _ ↦ le_rfl) ?_
      intro D _ _ s _ _ _
      exact ⟨univ, ⟨fun _ _ _ _ ↦ mem_univ _, fun D hD _ _ _ _ ↦
        hD.imp fun d hd ↦ ⟨hd, mem_univ d⟩⟩, mem_univ s, fun _ _ _ _ _ ↦ le_rfl⟩
    refine ⟨?_, fun hmeet ↦ ?_⟩
    · obtain ⟨N₁, h₁'⟩ := bound e₁ he₁r hpe₁ hqe₁
      obtain ⟨N₂, h₂'⟩ := bound e₂ he₂r hpe₂ hqe₂
      obtain ⟨z, hzS, hzW⟩ := hpick (max N₁ N₂)
      have hz := hSUV z hzS
      exact ⟨h.val z, (hSp z hzS).1, (hSp z hzS).2,
        h₁' z hz.1 hz.2 fun h ↦ hzW (hWm (le_max_left _ _) h),
        h₂' z hz.1 hz.2 fun h ↦ hzW (hWm (le_max_right _ _) h)⟩
    · by_contra hcon
      choose z hzS hzW using hpick
      have hbad : ∀ n, ∃ e, (e ≤ r ∧ p ≤ e ∧ q ≤ e) ∧ ¬ h.val (z n) ≤ e := by
        intro n
        by_contra hn
        refine hcon ⟨h.val (z n), (hSp _ (hzS n)).1, (hSp _ (hzS n)).2, fun e h1 h2 h3 ↦ ?_⟩
        by_contra h4
        exact hn ⟨e, ⟨h1, h2, h3⟩, h4⟩
      choose e he hne using hbad
      let Up := {d : P // d ≤ r ∧ p ≤ d ∧ q ≤ d}
      have hm : ∀ d₁ d₂ : Up, ∃ m : Up, m.val ≤ d₁.val ∧ m.val ≤ d₂.val := by
        intro d₁ d₂
        obtain ⟨m, h1, h2, h3, h4⟩ := hmeet d₁.val d₂.val d₁.property.1 d₁.property.2.1
          d₁.property.2.2
          d₂.property.1 d₂.property.2.1 d₂.property.2.2
        exact ⟨⟨m, h1.trans d₁.property.1, h3, h4⟩, h1, h2⟩
      choose meet hmeet₁ hmeet₂ using hm
      let d : ℕ → Up := fun n ↦
        Nat.rec ⟨e 0, he 0⟩ (fun n x ↦ meet x ⟨e (n + 1), he (n + 1)⟩) n
      have hda : Antitone fun n ↦ (d n).val :=
        antitone_nat_of_succ_le fun n ↦ hmeet₁ (d n) _
      have hde : ∀ n, (d n).val ≤ e n := by
        intro n
        cases n with
        | zero => exact le_rfl
        | succ n => exact hmeet₂ (d n) _
      have hex : ∀ x, ∃ n, x ∈ U → x ∈ V → x ∈ W n := by
        intro x
        by_cases hx : x ∈ U ∧ x ∈ V
        · obtain ⟨n, hn⟩ := hUVW x hx.1 hx.2
          exact ⟨n, fun _ _ ↦ hn⟩
        · exact ⟨0, fun h1 h2 ↦ (hx ⟨h1, h2⟩).elim⟩
      let j : P → ℕ := fun x ↦ Nat.find (hex x)
      have hj : ∀ x, x ∈ U → x ∈ V → x ∈ W (j x) := fun x ↦ Nat.find_spec (hex x)
      have hjle : ∀ x n, x ∈ W n → j x ≤ n := fun x n h ↦ Nat.find_min' (hex x) fun _ _ ↦ h
      obtain ⟨N, hN⟩ := approx (fun _ x ↦ (d (j x)).val) (fun x _ _ _ _ ↦ (d (j x)).property.1)
        (fun _ _ _ _ _ ↦ le_rfl) fun N ↦ by
          refine mod N (fun x ↦ (d (j x)).val) (fun x _ _ _ ↦ (d (j x)).property) ?_ ?_
          · intro x y hxy hxU hxV _
            exact hda (hjle y _ ((hWs _).1 x (hj x hxU hxV) y hxy))
          · intro D _ _ s _ hsU hsV
            exact ⟨W (j s), hWs _, hj s hsU hsV, fun x _ _ _ hx ↦ hda (hjle x _ hx)⟩
      have hzN := hSUV _ (hzS N)
      have hjN : N ≤ j (z N) := by
        by_contra hlt
        exact hzW N (hWm (Nat.le_of_lt (Nat.lt_of_not_le hlt)) (hj _ hzN.1 hzN.2))
      exact hne N ((hN _ hzN.1 hzN.2 (hzW N)).trans ((hda hjN).trans (hde N)))
  exact idealsComplete hP hbot key

/-- Without Lawson compactness every principal ideal is a complete lattice. -/
private theorem noncompactCase (hP : IsContinuousDCPO P) (hbot : ∃ bot : P, ∀ x : P, bot ≤ x)
    (hB : ∃ B : Set P, B.Countable ∧ ∀ x : P,
      {b ∈ B | WayBelow b x}.Nonempty ∧
      DirectedOn (· ≤ ·) {b ∈ B | WayBelow b x} ∧
      IsLUB {b ∈ B | WayBelow b x} x)
    (hE : IsContinuousDCPO (E P)) (F : Ultrafilter P)
    (hF : ∀ t, ¬ (F : Filter P) ≤ @nhds P (lawson P) t) : IsContinuousLDomain P := by
  classical
  obtain ⟨bot, hbot⟩ := hbot
  obtain ⟨B, hBc, hB⟩ := hB
  set A : Set P := {a₀ | ∃ a, WayBelow a₀ a ∧ {z | WayBelow a z} ∈ F} with hA
  have hbotA : bot ∈ A := by
    refine ⟨bot, wb_bot hbot bot, ?_⟩
    have : {z | WayBelow bot z} = univ := eq_univ_of_forall fun z ↦ wb_bot hbot z
    rw [this]
    exact univ_mem
  have hnd : ¬ DirectedOn (· ≤ ·) A := by
    intro hdir
    obtain ⟨t, ht⟩ := hP.1 A ⟨bot, hbotA⟩ hdir
    refine hF t (le_lawson _ t (fun U hU htU ↦ ?_) fun d hd ↦ ?_)
    · obtain ⟨a₀, ⟨a, ha, haF⟩, ha₀U⟩ := hU.2 A ⟨bot, hbotA⟩ hdir t ht htU
      refine mem_of_superset haF fun z hz ↦ hU.1 a₀ ha₀U z ?_
      exact (wb_le ha).trans (wb_le hz)
    · refine Ultrafilter.compl_mem_iff_notMem.2 fun hdF ↦ hd (wb_le_of hP fun e he ↦ ?_)
      obtain ⟨a, hea, had⟩ := wb_interp hP he
      exact ht.1 ⟨a, hea, mem_of_superset hdF fun z hz ↦ wb_mono le_rfl had hz⟩
  obtain ⟨a₀, ⟨a, ha₀, haF⟩, b₀, ⟨b, hb₀, hbF⟩, hno⟩ : ∃ a₀ ∈ A, ∃ b₀ ∈ A,
      ∀ c ∈ A, a₀ ≤ c → ¬ b₀ ≤ c := by
    by_contra h
    refine hnd fun x hx y hy ↦ ?_
    by_contra hxy
    exact h ⟨x, hx, y, hy, fun c hc h1 h2 ↦ hxy ⟨c, hc, h1, h2⟩⟩
  set U : Set P := {z | WayBelow a₀ z} with hU
  set V : Set P := {z | WayBelow b₀ z} with hV
  have hUs : IsScottOpen U := scott_up hP _
  have hVs : IsScottOpen V := scott_up hP _
  set S : Set P := {z | WayBelow a z} ∩ {z | WayBelow b z} with hS
  have hSF : S ∈ F := inter_mem haF hbF
  have hSUV : ∀ z ∈ S, z ∈ U ∧ z ∈ V := fun z hz ↦
    ⟨wb_mono le_rfl ha₀ (wb_le hz.1), wb_mono le_rfl hb₀ (wb_le hz.2)⟩
  set C : Set P := {c ∈ B | c ∈ U ∧ c ∈ V} with hC
  have hcover : ∀ z, z ∈ U → z ∈ V → ∃ c ∈ C, WayBelow c z := by
    intro z hzU hzV
    obtain ⟨a₁, h1, h1z⟩ := wb_interp hP (show WayBelow a₀ z from hzU)
    obtain ⟨b₁, h2, h2z⟩ := wb_interp hP (show WayBelow b₀ z from hzV)
    obtain ⟨c₁, ⟨hc₁B, hc₁⟩, h3⟩ := h1z _ (hB z).1 (hB z).2.1 z (hB z).2.2 le_rfl
    obtain ⟨c₂, ⟨hc₂B, hc₂⟩, h4⟩ := h2z _ (hB z).1 (hB z).2.1 z (hB z).2.2 le_rfl
    obtain ⟨c, ⟨hcB, hcz⟩, h5, h6⟩ := (hB z).2.1 c₁ ⟨hc₁B, hc₁⟩ c₂ ⟨hc₂B, hc₂⟩
    exact ⟨c, ⟨hcB, wb_mono le_rfl h1 (h3.trans h5), wb_mono le_rfl h2 (h4.trans h6)⟩, hcz⟩
  have hnotF : ∀ c ∈ C, {z | WayBelow c z} ∉ F := by
    intro c hc hcF
    obtain ⟨a₁, h1, h1c⟩ := wb_interp hP (show WayBelow a₀ c from hc.2.1)
    obtain ⟨b₁, h2, h2c⟩ := wb_interp hP (show WayBelow b₀ c from hc.2.2)
    obtain ⟨w, hw, h3, h4⟩ := wb_common hP h1c h2c
    exact hno w ⟨c, hw, hcF⟩ ((wb_le h1).trans h3) ((wb_le h2).trans h4)
  have hCne : C.Nonempty := by
    obtain ⟨z, hz⟩ := F.nonempty_of_mem hSF
    obtain ⟨c, hc, _⟩ := hcover z (hSUV z hz).1 (hSUV z hz).2
    exact ⟨c, hc⟩
  obtain ⟨c, hc⟩ := (hBc.mono (show C ⊆ B from fun _ h ↦ h.1)).exists_eq_range hCne
  have hcC : ∀ n, c n ∈ C := fun n ↦ hc ▸ mem_range_self n
  set W : ℕ → Set P := fun n ↦ ⋃ i ∈ Iic n, {z | WayBelow (c i) z} with hW
  have hWs : ∀ n, IsScottOpen (W n) := fun n ↦ scott_union _ _ fun i _ ↦ scott_up hP _
  have hWm : ∀ {m n}, m ≤ n → W m ⊆ W n := fun {m n} h ↦
    biUnion_subset_biUnion_left (Iic_subset_Iic.2 h)
  have hWUV : ∀ n, ∀ z ∈ W n, z ∈ U ∧ z ∈ V := by
    intro n z hz
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.1 hz
    have := (hcC i).2
    exact ⟨wb_mono le_rfl this.1 (wb_le hi), wb_mono le_rfl this.2 (wb_le hi)⟩
  have hUVW : ∀ z, z ∈ U → z ∈ V → ∃ n, z ∈ W n := by
    intro z h1 h2
    obtain ⟨d, hd, hdz⟩ := hcover z h1 h2
    rw [hc] at hd
    obtain ⟨n, rfl⟩ := hd
    exact ⟨n, mem_iUnion₂.2 ⟨n, le_refl n, hdz⟩⟩
  have hpick : ∀ n, ∃ z ∈ S, z ∉ W n := by
    intro n
    have h1 : (⋂ i ∈ Iic n, {z | WayBelow (c i) z}ᶜ) ∈ (F : Filter P) :=
      (biInter_mem (finite_Iic n)).2 fun i _ ↦
        Ultrafilter.compl_mem_iff_notMem.2 (hnotF _ (hcC i))
    obtain ⟨z, hzS, hz⟩ := F.nonempty_of_mem (inter_mem hSF h1)
    refine ⟨z, hzS, fun h ↦ ?_⟩
    obtain ⟨i, hi, hiz⟩ := mem_iUnion₂.1 h
    exact mem_iInter₂.1 hz i hi hiz
  refine principal hP hbot hE U V hUs hVs W hWs (fun _ _ h ↦ hWm h) hUVW a b ha₀ hb₀ fun n ↦ ?_
  obtain ⟨z, hzS, hzW⟩ := hpick n
  exact ⟨z, wb_le hzS.1, wb_le hzS.2, (hSUV z hzS).1, (hSUV z hzS).2, hzW⟩

end Maps

/-- A countably based continuous dcpo with least element whose dcpo of Scott-continuous self-maps
is continuous is finitely separated or a continuous L-domain. -/
theorem proved : LawsonMisloveCountablyBasedFsLargestCcc := by
  intro P _ hP hbot hB hE
  by_cases hc : ∀ F : Ultrafilter P, ∃ t, (F : Filter P) ≤ @nhds P (lawson P) t
  · exact Or.inl (compactCase hP hbot hE hc)
  · obtain ⟨F, hF⟩ := not_forall.1 hc
    exact Or.inr (noncompactCase hP hbot hB hE F fun t h ↦ hF ⟨t, h⟩)

end TopologyByExample.OpenProblems.Resolved.TbeOp0799
