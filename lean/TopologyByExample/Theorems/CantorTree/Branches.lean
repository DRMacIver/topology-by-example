/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.BranchData

/-!
# Selecting monochromatic branches

We retain finitely many pins at each split. Two different binary paths share no point
off the core, so fewer than continuum many forbidden points cannot block all paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
noncomputable section
open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.MetricZFC.Tree
open MillerPlane Conj5Carrier
variable {D : Core} (T : Tree D)

private theorem limitGraph (u : ℕ → Set (ℝ × ℝ)) (hu : ∀ n, u n ∈ T.nodes)
    (hm : Antitone u) (ht : ∀ n : ℕ, Thin (u (n+1)) (1 / (n+1 : ℝ))) :
    ∃ f : C(cantorSet, ℝ), ∀ x : cantorSet, ∀ y : ℝ,
      y = f x ↔ ∀ n, (x.val, y) ∈ u n := by
  have hc : ∀ n, IsCompact (u n) := fun n ↦ T.compact _ (hu n)
  have hex (x : cantorSet) : ∃ y, ∀ n, (x.val, y) ∈ u n := by
    let v := fun n ↦ u n ∩ Prod.fst ⁻¹' {x.val}
    have hv : ∀ n, IsCompact (v n) := fun n ↦
      (hc n).inter_right (isClosed_singleton.preimage continuous_fst)
    have hn (n) : (v n).Nonempty := by
      obtain ⟨y, hy⟩ := T.covers _ (hu n) x
      exact ⟨(x.val, y), hy, rfl⟩
    obtain ⟨⟨a, b⟩, hab⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      v (fun i ↦ inter_subset_inter_left _ (hm (Nat.le_succ i))) hn (hv 0)
        (fun i ↦ (hv i).isClosed)
    have he : a = x.val := (mem_iInter.mp hab 0).2
    subst a
    exact ⟨b, fun n ↦ (mem_iInter.mp hab n).1⟩
  choose f hf using hex
  have he (x : cantorSet) (y : ℝ) : y = f x ↔ ∀ n, (x.val, y) ∈ u n := by
    refine ⟨fun h ↦ h.symm ▸ hf x, fun h ↦ ?_⟩
    by_contra hn
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    exact hn.not_ge (ht n _ _ _ (h _) (hf x _))
  have hfc : Continuous f := by
    apply continuous_iff_isClosed.mpr
    intro s hs
    have hk : IsCompact (⋂ n, u n) :=
      (hc 0).of_isClosed_subset (isClosed_iInter fun n ↦ (hc n).isClosed)
        (iInter_subset u 0)
    have eq : f ⁻¹' s = (Subtype.val : cantorSet → ℝ) ⁻¹'
        (Prod.fst '' ((⋂ n, u n) ∩ Prod.snd ⁻¹' s)) := by
      ext x
      constructor
      · intro hx
        exact ⟨(x.val, f x), ⟨mem_iInter.mpr (hf x), hx⟩, rfl⟩
      · rintro ⟨⟨a, b⟩, ⟨hab, hb⟩, ha⟩
        change a = x.val at ha
        subst a
        change f x ∈ s
        exact (he x b |>.mpr (mem_iInter.mp hab)) ▸ (show b ∈ s from hb)
    rw [eq]
    exact ((hk.inter_right (hs.preimage continuous_snd)).image continuous_fst).isClosed.preimage
      continuous_subtypeVal
  exact ⟨⟨f, hfc⟩, he⟩

private theorem pattern (u : ℕ → Set (ℝ × ℝ)) (hu : ∀ n, u n ∈ T.nodes)
    (f : C(cantorSet, ℝ)) (hf : ∀ x : cantorSet, ∀ y : ℝ,
      y = f x ↔ ∀ n, (x.val, y) ∈ u n) :
    ∃ c : Set (Set (ℝ × ℝ)), ∀ x : cantorSet, ∀ y : ℝ, (x.val, y) ∉ pins D →
      (y = f x ↔ ∀ B ∈ T.nodes, ((x.val, y) ∈ B ↔ B ∈ c)) := by
  refine ⟨{B | ∃ n, u n ⊆ B}, ?_⟩
  intro x y hp
  rw [hf]
  constructor
  · intro h B hB
    refine ⟨fun hb ↦ ?_, fun ⟨n, hn⟩ ↦ hn (h n)⟩
    by_contra hnot
    obtain ⟨z, hz, hne⟩ := T.thick _ hB _ hb hp
    apply hne
    apply (hf x z).mpr _ |>.trans ((hf x y).mpr h).symm
    intro n
    rcases T.nested _ (hu n) _ hB with hn | hn | hn
    · exact False.elim (hnot ⟨n, hn⟩)
    · exact hn hz
    · exact False.elim (hp (hn ⟨h n, hb⟩))
  · exact fun h n ↦ (h _ (hu n)).mpr ⟨n, subset_rfl⟩

private structure State (B : Set (ℝ × ℝ)) (L : Set carrier) where
  node : Set (ℝ × ℝ)
  valid : node ∈ T.nodes
  sub : node ⊆ B
  keep : Finset (ℝ × ℝ)
  stored : ↑keep ⊆ node ∩ pins D
  marked : ↑keep ⊆ Subtype.val '' L

variable {T} {B : Set (ℝ × ℝ)} {L : Set carrier}
private def Supply (T : Tree D) (B : Set (ℝ × ℝ)) (L : Set carrier)
    (W : Set cantorSet) : Prop :=
  ∀ A ∈ T.nodes, A ⊆ B → ∀ U : Set cantorSet, IsOpen U → U.Nonempty → U ⊆ W →
    ∃ x ∈ U, ∃ y : ℝ, (x.val, y) ∈ A ∩ pins D ∩ (Subtype.val '' L)

private structure Advances (s t : State T B L) (U : Set cantorSet) (p : D.points)
    (n : ℕ) : Prop where
  sub : t.node ⊆ s.node
  grows : s.keep ⊆ t.keep
  hit : ∃ x ∈ U, ∃ y : ℝ, (x.val, y) ∈ t.keep
  avoids : p.val ∉ L → p.val.val ∉ t.node
  thin : Thin t.node (1 / (n+1 : ℝ))

private theorem advance {W : Set cantorSet} (hs : Supply T B L W)
    (s : State T B L) (U : Set cantorSet) (ho : IsOpen U) (hn : U.Nonempty)
    (hw : U ⊆ W) (p : D.points) (n : ℕ) :
    ∃ g : Bool → State T B L, (∀ i, Advances s (g i) U p n) ∧
      (g false).node ∩ (g true).node ⊆ pins D := by
  classical
  obtain ⟨x, hx, y, ⟨hy, hp⟩, hl⟩ := hs _ s.valid s.sub U ho hn hw
  let F := insert (x.val, y) s.keep
  let H : Finset (ℝ × ℝ) := if p.val ∈ L then ∅ else {p.val.val}
  have hF : ↑F ⊆ s.node ∩ pins D := by
    simp only [F, Finset.coe_insert]
    exact insert_subset ⟨hy, hp⟩ s.stored
  have hL : ↑F ⊆ Subtype.val '' L := by
    simpa only [F, Finset.coe_insert] using insert_subset hl s.marked
  have hH : ↑H ⊆ pins D := by
    intro z hz
    by_cases h : p.val ∈ L
    · simp [H, h] at hz
    · have he : z = p.val.val := by simpa [H, h] using hz
      exact ⟨p.val, p.property, he.symm⟩
  have hd : Disjoint F H := by
    refine Finset.disjoint_left.mpr fun z hz hz' ↦ ?_
    by_cases h : p.val ∈ L
    · simp [H, h] at hz'
    · have he : z = p.val.val := by simpa [H, h] using hz'
      obtain ⟨w, hw', he'⟩ := hL hz
      exact h (Subtype.val_injective (he'.trans he) ▸ hw')
  obtain ⟨A, hA, E, hE, ha, he, hkeep, hav, ta, te, hdis⟩ :=
    T.fork _ s.valid F H hF hH hd (1 / (n+1 : ℝ)) (by positivity)
  have aux (Y : Set (ℝ × ℝ)) (hy' : Y ∈ T.nodes) (hys : Y ⊆ s.node) (hf : ↑F ⊆ Y)
      (hsy : Y ⊆ A ∪ E) (ht : Thin Y (1 / (n+1 : ℝ))) :
      ∃ t : State T B L, t.node = Y ∧ Advances s t U p n := by
    refine ⟨⟨Y, hy', hys.trans s.sub, F, subset_inter hf (hF.trans inter_subset_right), hL⟩,
      rfl, hys, Finset.subset_insert _ _, ⟨x, hx, y, Finset.mem_insert_self _ _⟩, ?_, ht⟩
    intro h hmem
    exact hav.notMem_of_mem_left (hsy hmem) (by simp [H, h])
  obtain ⟨a, ha', haa⟩ := aux A hA ha (hkeep.trans inter_subset_left) subset_union_left ta
  obtain ⟨e, he', hee⟩ := aux E hE he (hkeep.trans inter_subset_right) subset_union_right te
  exact ⟨fun i ↦ if i then e else a, by rintro (_ | _) <;> assumption,
    by simpa [ha', he'] using hdis⟩

private theorem select {W : Set cantorSet} (hB : B ∈ T.nodes)
    (hs : Supply T B L W) (ho : IsOpen W) (hne : W.Nonempty)
    {F : Set carrier} (hF : #F < continuum) :
    ∃ b : Branch T W L F, ∀ x : cantorSet, (x.val, b.f x) ∈ B := by
  classical
  obtain ⟨base, hc, h0, hb⟩ := exists_countable_basis cantorSet
  let windows := {U ∈ base | U ⊆ W}
  have hwin : windows.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨U, hu, _, hs'⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨U, hu, hs'⟩
  obtain ⟨U, hU⟩ := (hc.mono (show windows ⊆ base from sep_subset _ _)).exists_eq_range hwin
  have hw (n : ℕ) : U n ∈ windows := hU ▸ mem_range_self n
  obtain ⟨p, hp⟩ := D.countable.exists_eq_range D.dense.nonempty
  let q := fun n ↦ (⟨p n, hp ▸ mem_range_self n⟩ : D.points)
  choose step hstep hd using fun n (s : State T B L) ↦
    advance hs s (U n) (hb.isOpen (hw n).1)
      (Set.ne_empty_iff_nonempty.mp (fun h ↦ h0 (h ▸ (hw n).1))) (hw n).2 (q n) n
  let init : State T B L := ⟨B, hB, subset_rfl, ∅, by simp, by simp⟩
  let path (a : ℕ → Bool) : ℕ → State T B L := Nat.rec init fun n s ↦ step n s (a n)
  have adv (a : ℕ → Bool) (n : ℕ) :
      Advances (path a n) (path a (n+1)) (U n) (q n) n := hstep n _ _
  have mono (a : ℕ → Bool) : Antitone (fun n ↦ (path a n).node) :=
    antitone_nat_of_succ_le fun n ↦ (adv a n).sub
  have same (a b : ℕ → Bool) (z : ℝ × ℝ) (hz : z ∉ pins D)
      (ha : ∀ n, z ∈ (path a n).node) (hb' : ∀ n, z ∈ (path b n).node) : a = b := by
    have aux (n : ℕ) : path a n = path b n ∧ a n = b n := by
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        have e : path a n = path b n := by
          cases n with
          | zero => rfl
          | succ k =>
            change step k (path a k) (a k) = step k (path b k) (b k)
            rw [(ih k (Nat.lt_succ_self _)).1, (ih k (Nat.lt_succ_self _)).2]
        have h1 : z ∈ (step n (path a n) (a n)).node := ha (n+1)
        have h2 : z ∈ (step n (path b n) (b n)).node := hb' (n+1)
        rw [e] at h1
        refine ⟨e, ?_⟩
        cases aa : a n <;> cases bb : b n <;> try rfl
        · rw [aa] at h1
          rw [bb] at h2
          exact False.elim (hz (hd n _ ⟨h1, h2⟩))
        · rw [aa] at h1
          rw [bb] at h2
          exact False.elim (hz (hd n _ ⟨h2, h1⟩))
    exact funext fun n ↦ (aux n).2
  have hex : ∃ a : ℕ → Bool, ∀ z : F, z.val ∉ D.points →
      ¬∀ n, z.val.val ∈ (path a n).node := by
    by_contra! hn
    choose z hz hmem using hn
    have hi : Function.Injective z := by
      rintro a b he
      refine same a b (z a).val.val ?_ (hmem a) (he.symm ▸ hmem b)
      rintro ⟨w, hw', he'⟩
      exact hz a (Subtype.val_injective he' ▸ hw')
    exact hF.not_ge (by simpa using Cardinal.mk_le_of_injective hi)
  obtain ⟨a, ha⟩ := hex
  let u := fun n ↦ (path a n).node
  have hu (n) : u n ∈ T.nodes := (path a n).valid
  obtain ⟨f, hf⟩ := T.limitGraph u hu (mono a) (fun n ↦ (adv a n).thin)
  have hin (x : cantorSet) : (x.val, f x) ∈ B := (hf x _).mp rfl 0
  refine ⟨⟨f, fun x ↦ T.sub _ hB (hin x), ?_, ?_, ?_, T.pattern u hu f hf⟩, hin⟩
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hv hvx
    obtain ⟨O, hO, _, hsub⟩ := hb.exists_subset_of_mem_open
      (show x ∈ V ∩ W from ⟨hvx, hx⟩) (hv.inter ho)
    have hwO : O ∈ windows := ⟨hO, hsub.trans inter_subset_right⟩
    obtain ⟨n, rfl⟩ := hU ▸ hwO
    obtain ⟨t, ht, y, hy⟩ := (adv a n).hit
    have hkeep : Monotone (fun m ↦ (path a m).keep) :=
      monotone_nat_of_le_succ fun i ↦ (adv a i).grows
    have hyf : y = f t := by
      apply (hf t y).mpr
      intro m
      exact mono a (le_max_left m (n+1)) (((path a _).stored
        (hkeep (le_max_right m (n+1)) hy)).1)
    subst y
    exact ⟨t, (hsub ht).1, ((path a (n+1)).stored hy).2⟩
  · intro x _ w hw' he
    obtain ⟨n, rfl⟩ := hp ▸ hw'
    by_contra hn
    apply (adv a n).avoids hn
    change (p n).val ∈ u (n+1)
    rw [he]
    exact (hf x _).mp rfl (n+1)
  · intro x w hw' hn he
    apply ha ⟨w, hw'⟩ hn
    change ∀ n, w.val ∈ u n
    rw [he]
    exact (hf x _).mp rfl

private theorem supply (T : Tree D) (R : Set carrier) :
    ∃ B ∈ T.nodes, ∃ W : Set cantorSet, IsOpen W ∧ W.Nonempty ∧
      ∃ L : Set carrier, (L = R ∨ L = Rᶜ) ∧ Supply T B L W := by
  classical
  by_cases hr : Supply T T.root R univ
  · exact ⟨_, T.start, _, isOpen_univ, ⟨⟨0, zero_mem_cantorSet⟩, mem_univ _⟩, R, .inl rfl, hr⟩
  unfold Supply at hr
  push Not at hr
  obtain ⟨B, hB, _, W, ho, hn, _, hmiss⟩ := hr
  refine ⟨B, hB, W, ho, hn, Rᶜ, .inr rfl, ?_⟩
  intro A hA hsub U hU hu hwu
  obtain ⟨x, ⟨y, hy, hp⟩, hx⟩ := (T.dense _ hA).exists_mem_open hU hu
  refine ⟨x, hx, y, ⟨hy, hp⟩, ?_⟩
  obtain ⟨p, hpd, he⟩ := hp
  exact ⟨p, fun h ↦ hmiss x (hwu hx) y ⟨⟨hsub hy, ⟨p, hpd, he⟩⟩, ⟨p, h, he⟩⟩, he⟩

/-- A monochromatic pair of branch graphs avoids all the prescribed noncore points. -/
theorem hasBranches (T : Tree D) : HasBranches T := by
  intro R F hF
  obtain ⟨B, hB, W, ho, hn, L, hl, hs⟩ := T.supply R
  obtain ⟨A, hA, E, hE, ha, he, V, hV, hv, hw, q, hq⟩ := T.split B hB W ho hn
  obtain ⟨a, hfa⟩ := select hA (W := V) (L := L)
    (fun _ h sub _ o n w ↦ hs _ h (sub.trans ha) _ o n (w.trans hw)) hV hv hF
  obtain ⟨e, hfe⟩ := select hE (W := V) (L := L)
    (fun _ h sub _ o n w ↦ hs _ h (sub.trans he) _ o n (w.trans hw)) hV hv hF
  exact ⟨V, L, hV, hv, hl, a, e, fun x hx ↦
    ((hq x hx _).1 (hfa x)).trans ((hq x hx _).2 (hfe x))⟩

end TopologyByExample.MetricZFC.Tree
