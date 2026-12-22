/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
import Mathlib.Analysis.Real.Cardinality

/-!
# A locally path connected space whose only proper retracts are points

Attach open rays in stages to the circle with a doubled sequence. Each assigned
ray has two prescribed limits at zero. The incidence pattern forces a retraction
fixing an interval to fix the entire space. Compact paths visit finitely
many rays, so injective paths with endpoints in the circle cannot leave it.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.MarkerRays

noncomputable section

/-! ### Incidence data

Ordinary points belong to the base or an open ray. Each pair of distinct points on
one ray indexes a marker. Its third neighbour lies off that ray. The fractional part
of the reciprocal gap encodes this neighbour, so every point off the ray occurs as a
third neighbour of pairs in every open interval of the ray. -/

private abbrev B := CircleDoubledSequence
private abbrev R := Ioi (0 : ℝ)
private abbrev Index := ℕ × ℝ
private abbrev Ordinary := B ⊕ Index × R
private abbrev Mark := {p : Index × R × R // p.2.1 < p.2.2}

private def origin : Ordinary := .inl (.pt 1)

private def line (i : Index) (t : R) : Ordinary := .inr (i,t)

private lemma mkR : #R ≤ 𝔠 := mk_real ▸ Cardinal.mk_set_le _

private lemma mkOrd : #Ordinary ≤ 𝔠 := by
  have hb : #B ≤ 𝔠 := by
    let g : B → ℂ ⊕ ℕ
      | .pt z => .inl z
      | .twin n => .inr n
    have hg : Function.Injective g := by
      rintro (z|n) (w|m) h <;> simp only [g, Sum.inl.injEq, Sum.inr.injEq,
        CircleDoubledSequence.pt.injEq, CircleDoubledSequence.twin.injEq, reduceCtorEq] at h ⊢
      · exact Subtype.ext h
      · exact h
    apply (Cardinal.mk_le_of_injective hg).trans
    simp [mk_sum]
  simp only [mk_sum, mk_prod, mk_nat, mk_real, lift_id, aleph0_mul_continuum]
  calc
    _ ≤ 𝔠 + 𝔠 * 𝔠 := by gcongr; exact mkR
    _ = _ := by simp

private def code : Ordinary ↪ Ioo (0 : ℝ) 1 :=
  Classical.choice ((show #Ordinary ≤ #(Ioo (0 : ℝ) 1) by
    rw [mk_Ioo_real zero_lt_one]; exact mkOrd) : Nonempty _)

private def color (d : ℝ) : Ordinary :=
  letI : Nonempty Ordinary := ⟨origin⟩
  Function.invFun (fun p ↦ (code p : ℝ)) (Int.fract d⁻¹)

private theorem small_color (p : Ordinary) {r : ℝ} (hr : 0 < r) :
    ∃ d ∈ Ioo (0 : ℝ) r, color d = p := by
  obtain ⟨n, hn⟩ := exists_nat_gt r⁻¹
  have hp := (code p).property
  have h : r⁻¹ < (n : ℝ) + code p := by linarith [hp.1]
  refine ⟨((n : ℝ) + code p)⁻¹, ⟨inv_pos.mpr ((inv_pos.mpr hr).trans h),
    (inv_lt_comm₀ ((inv_pos.mpr hr).trans h) hr).mpr h⟩, ?_⟩
  unfold color
  rw [inv_inv, Int.fract_natCast_add, Int.fract_eq_self.mpr ⟨hp.1.le, hp.2⟩]
  exact Function.leftInverse_invFun (Subtype.val_injective.comp code.injective) p

private def off (i : Index) (p : Ordinary) : Prop := ∀ t, p ≠ line i t

private def target (m : Mark) : Ordinary := by
  classical
  let p := color (m.val.2.2 - m.val.2.1 : ℝ)
  exact if off m.val.1 p then p else origin

private def near (m : Mark) (p : Ordinary) : Prop :=
  p = line m.val.1 m.val.2.1 ∨ p = line m.val.1 m.val.2.2 ∨ p = target m

private theorem target_off (m : Mark) : off m.val.1 (target m) := by
  unfold target
  dsimp
  split
  · assumption
  exact fun _ h ↦ by cases h

private theorem mark_unique (m n : Mark) (h : near n (line m.val.1 m.val.2.1))
    (k : near n (line m.val.1 m.val.2.2)) : m = n := by
  obtain ⟨⟨i,a,b⟩,hab⟩ := m
  obtain ⟨⟨j,c,d⟩,hcd⟩ := n
  have ht := target_off (⟨(j,c,d),hcd⟩ : Mark)
  simp only [near, line, Sum.inr.injEq, Prod.mk.injEq] at h k
  change a < b at hab
  change c < d at hcd
  rcases h with ⟨h,rfl⟩|⟨h,rfl⟩|h <;> rcases k with ⟨k,rfl⟩|⟨k,rfl⟩|k
  all_goals subst_vars
  all_goals first | rfl | exact (ht _ h.symm).elim | exact (ht _ k.symm).elim |
    exact (lt_irrefl _ hab).elim | exact (lt_asymm hab hcd).elim |
    exact (hab.ne (congrArg Prod.snd (Sum.inr.inj (h.trans k.symm)))).elim

private theorem get_mark (i : Index) (p : Ordinary) (hp : off i p)
    {a b : R} (hab : a < b) :
    ∃ m : Mark, m.val.1 = i ∧ a < m.val.2.1 ∧ m.val.2.2 < b ∧ target m = p := by
  obtain ⟨c,hac,hcb⟩ := exists_between hab
  obtain ⟨d, ⟨hd,hd'⟩,he⟩ := small_color p (sub_pos.mpr (show c.val < b.val from hcb))
  let e : R := ⟨c.val + d, add_pos c.property hd⟩
  let m : Mark := ⟨(i,c,e), lt_add_of_pos_right c.val hd⟩
  refine ⟨m,rfl,hac,show c.val + d < b.val by linarith,?_⟩
  simp [target, m, e, he, hp]

/-! ### Realizing the incidences

Each incidence gets its own ray. The first coordinate of its index records the rank
of the ordinary endpoint, so a ray point has strictly higher rank than that endpoint.
An unused ray has just one endpoint at the origin. The topology is final for the base
and the maps from the real line that send the nonpositive half to one endpoint. -/

private abbrev Edge := {e : Mark × Ordinary // near e.1 e.2}

private def label : Edge ↪ ℝ := by
  have hm : #Mark ≤ 𝔠 := by
    apply (Cardinal.mk_subtype_le _).trans
    simp only [mk_prod, mk_nat, mk_real, lift_id, aleph0_mul_continuum]
    calc
      _ ≤ 𝔠 * (𝔠 * 𝔠) := by gcongr <;> exact mkR
      _ = _ := by simp
  have he : #Edge ≤ #ℝ := by
    apply (Cardinal.mk_subtype_le _).trans
    simp only [mk_prod, mk_real, lift_id]
    calc
      _ ≤ 𝔠 * 𝔠 := by gcongr; exact mkOrd
      _ = _ := by simp
  exact Classical.choice he

private def rank : Ordinary → ℕ
  | .inl _ => 0
  | .inr (i,_) => i.1 + 1

private def address (e : Edge) : Index := (rank e.val.2, label e)

private def lookup (i : Index) : Option Edge := by
  classical
  exact if h : ∃ e, address e = i then some h.choose else none

private theorem lookup_addr (e : Edge) : lookup (address e) = some e := by
  unfold lookup
  have h : ∃ e', address e' = address e := ⟨e,rfl⟩
  rw [dite_eq_left h]
  exact congrArg some (label.injective (congrArg Prod.snd h.choose_spec))

private def root (i : Index) := ((lookup i).map fun e ↦ e.val.2).getD origin

private theorem rank_root (i : Index) : rank (root i) ≤ i.1 := by
  unfold root lookup
  split
  · rename_i h
    exact le_of_eq (congrArg Prod.fst h.choose_spec)
  exact Nat.zero_le _

private inductive X
  | pt (p : Ordinary)
  | mark (m : Mark)

open X

private def base (b : B) := pt (.inl b)
private def ray (i : Index) (t : R) := pt (line i t)

private def Parent (i : Index) : X → Prop
  | .pt p => root i = p
  | .mark m => ∃ e, lookup i = some e ∧ e.val.1 = m

private theorem adjacent {i : Index} {m : Mark} (h : Parent i (mark m)) :
    near m (root i) := by
  obtain ⟨e,h,rfl⟩ := h
  simp only [root,h,Option.map_some,Option.getD_some]
  exact e.property

private def edge (i : Index) (x : X) (s : ℝ) : X :=
  if h : 0 < s then ray i ⟨s,h⟩ else x

private instance : TopologicalSpace X where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ i x, Parent i x → IsOpen (edge i x ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, fun i x e ↦ (h.2 i x e).inter (k.2 i x e)⟩
  isOpen_sUnion _ h := by
    simp only [preimage_sUnion]
    exact ⟨isOpen_biUnion fun s hs ↦ (h s hs).1,
      fun i x e ↦ isOpen_biUnion fun s hs ↦ (h s hs).2 i x e⟩

private theorem cont_base : Continuous base := continuous_def.mpr fun _ h ↦ h.1

private theorem cont_edge {i : Index} {x : X} (h : Parent i x) :
    Continuous (edge i x) := continuous_def.mpr fun _ k ↦ k.2 _ _ h

private instance : LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr
  intro x U hU
  have aux {Y : Type} [TopologicalSpace Y] [LocallyPathConnectedSpace Y]
      {f : Y → X} (hf : Continuous f) : IsOpen (f ⁻¹' pathComponentIn U x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    have h := preimage_mono (f := f) pathComponentIn_subset hy
    apply mem_of_superset (((hU.preimage hf).pathComponentIn y).mem_nhds
      (mem_pathComponentIn_self h))
    intro z hz
    exact JoinedIn.trans hy ((JoinedIn.map hz hf.continuousOn).mono (image_preimage_subset f U))
  exact ⟨aux cont_base, fun _ _ e ↦ aux (cont_edge e)⟩

/-! ### Recognizing incidences from the topology

Incident vertices have no disjoint neighbourhoods. To prove converses, start from
disjoint open sets on the separate pieces and add short initial segments of rays
whenever an endpoint has been included. If one seed contains a marker, keep the
opposite seed and all added segments away from its three neighbours. -/

private def Faces (x y : X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty

private theorem Faces.symm {x y : X} (h : Faces x y) : Faces y x :=
  fun U V hu hv hy hx ↦ inter_comm V U ▸ h V U hv hu hx hy

private theorem Faces.map {x y : X} (h : Faces x y) {f : X → X} (hf : Continuous f) :
    Faces (f x) (f y) := by
  intro U V hu hv hx hy
  obtain ⟨z,hz⟩ := h _ _ (hu.preimage hf) (hv.preimage hf) hx hy
  exact ⟨f z,hz⟩

private theorem face {m : Mark} {p : Ordinary} (h : near m p) : Faces (mark m) (pt p) := by
  let e : Edge := ⟨(m,p),h⟩
  intro U V hu hv hm hp
  have hm' : Parent (address e) (mark m) := ⟨e, lookup_addr e,rfl⟩
  have hp' : Parent (address e) (pt p) := by
    change root (address e) = p
    rw [root, lookup_addr]
    rfl
  have aux {W : Set X} {x : X} (hw : IsOpen W) (hx : x ∈ W) (he : Parent (address e) x) :
      ∀ᶠ s in 𝓝[>] (0 : ℝ), edge (address e) x s ∈ W :=
    mem_nhdsWithin_of_mem_nhds ((hw.2 _ _ he).mem_nhds (by simpa [edge] using hx))
  obtain ⟨s,⟨hs, hsu⟩, hsv⟩ :=
    (((show ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < s from self_mem_nhdsWithin).and
      (aux hu hm hm')).and (aux hv hp hp')).exists
  exact ⟨ray (address e) ⟨s,hs⟩, by simpa [edge, show 0 < s from hs] using hsu,
    by simpa [edge, show 0 < s from hs] using hsv⟩

private theorem open_criterion {U : Set X} (hb : IsOpen (base ⁻¹' U))
    (hr : ∀ i, IsOpen (ray i ⁻¹' U))
    (ht : ∀ i x, Parent i x → x ∈ U → ∃ a : R, ∀ t < a, ray i t ∈ U) : IsOpen U := by
  refine ⟨hb, fun i x hx ↦ isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_⟩
  by_cases h : 0 < s
  · let t : R := ⟨s,h⟩
    have he : IsOpenEmbedding (@Subtype.val ℝ (fun s ↦ 0 < s)) :=
      isOpen_Ioi.isOpenEmbedding_subtypeVal
    have hmem : t ∈ ray i ⁻¹' U := by simpa [edge,h] using hs
    apply mem_of_superset ((he.isOpenMap _ (hr i)).mem_nhds (mem_image_of_mem _ hmem))
    rintro _ ⟨u,hu,rfl⟩
    simpa [edge,u.property] using hu
  obtain ⟨a,ha⟩ := ht i x hx (by simpa [edge,h] using hs)
  apply mem_of_superset (gt_mem_nhds ((le_of_not_gt h).trans_lt a.property))
  intro u hu
  change edge i x u ∈ U
  unfold edge
  split
  · exact ha _ hu
  simpa [edge,h] using hs

private def ht : X → R
  | .pt (.inr (_,t)) => t
  | _ => ⟨1,zero_lt_one⟩

private theorem thin {x : X} : ∃ a : R, a < ht x := by
  obtain ⟨r,hr,h⟩ := exists_between (ht x).property
  exact ⟨⟨r,hr⟩,h⟩

private theorem open_traces {U : Set X} (hf : U.Finite) :
    IsOpen (base ⁻¹' Uᶜ) ∧ ∀ i, IsOpen (ray i ⁻¹' Uᶜ) := by
  exact ⟨(hf.preimage (show Function.Injective base from fun _ _ h ↦
      Sum.inl.inj (pt.inj h)).injOn).isClosed.isOpen_compl,
    fun i ↦ (hf.preimage (show Function.Injective (ray i) from fun _ _ h ↦
      congrArg Prod.snd (Sum.inr.inj (pt.inj h))).injOn).isClosed.isOpen_compl⟩

private instance : T1Space X := by
  constructor
  intro x
  obtain ⟨hb,hr⟩ := open_traces (finite_singleton x)
  obtain ⟨a,ha⟩ := thin (x := x)
  apply isOpen_compl_iff.mp (open_criterion hb hr ?_)
  intro i y _ _
  refine ⟨a,fun t ht h ↦ ?_⟩
  exact (ht.trans ha).ne (congrArg MarkerRays.ht (show ray i t = x from h))

/-- Grow open sets by adding short initial segments at all incident vertices. -/
private inductive Grow (S : Set X) (a : R) : X → Prop
  | seed {x : X} (hx : x ∈ S) (hh : a < ht x) : Grow S a x
  | tail {i : Index} {x : X} {t : R} (hp : Parent i x) (hx : Grow S a x)
      (ha : t < a) : Grow S a (ray i t)

private theorem open_grow {S : Set X} {a : R} (hb : IsOpen (base ⁻¹' S))
    (hr : ∀ i, IsOpen (ray i ⁻¹' S)) : IsOpen {x | Grow S a x} := by
  apply open_criterion
  · have e : base ⁻¹' {x | Grow S a x} =
        (base ⁻¹' S) ∩ (fun _ : B ↦ (⟨1,zero_lt_one⟩ : R)) ⁻¹' Ioi a := by
      ext b
      exact ⟨fun h ↦ by cases (show Grow S a (base b) from h) with
                        | seed hx hh => exact ⟨hx,hh⟩, fun h ↦ .seed h.1 h.2⟩
    rw [e]
    exact hb.inter (isOpen_Ioi.preimage continuous_const)
  · intro i
    by_cases h : ∃ x, Parent i x ∧ Grow S a x
    · have e : ray i ⁻¹' {x | Grow S a x} = ((ray i ⁻¹' S) ∩ Ioi a) ∪ Iio a := by
        ext t
        constructor
        · intro ht
          cases (show Grow S a (ray i t) from ht) with
          | seed hx hh => exact Or.inl ⟨hx,hh⟩
          | tail _ _ h => exact Or.inr h
        rintro (⟨hx,hh⟩|hh)
        · exact .seed hx hh
        obtain ⟨x,hp,hx⟩ := h
        exact .tail hp hx hh
      rw [e]
      exact ((hr i).inter isOpen_Ioi).union isOpen_Iio
    have e : ray i ⁻¹' {x | Grow S a x} = (ray i ⁻¹' S) ∩ Ioi a := by
      ext t
      constructor
      · intro ht
        cases (show Grow S a (ray i t) from ht) with
        | seed hx hh => exact ⟨hx,hh⟩
        | tail hp hx _ => exact (h ⟨_,hp,hx⟩).elim
      exact fun h ↦ .seed h.1 h.2
    rw [e]
    exact (hr i).inter isOpen_Ioi
  exact fun _ _ hp hx ↦ ⟨a, fun _ hh ↦ .tail hp hx hh⟩

private def Avoid (a : R) (S T : Set X) : Prop :=
  ∀ m, mark m ∈ S → ∀ p, near m p → pt p ∉ T ∧ a < ht (pt p)

private theorem Avoid.grown {S T : Set X} {a : R} (h : Avoid a S T) {m : Mark} {p : Ordinary}
    (hm : Grow S a (mark m)) (hn : near m p) (hp : Grow T a (pt p)) : False := by
  cases hm with
  | seed hs _ =>
    obtain ⟨ht,ha⟩ := h _ hs _ hn
    cases hp with
    | seed hx _ => exact ht hx
    | tail _ _ h => exact (lt_asymm ha h)

private theorem separate {S T : Set X} {a : R} (hd : Disjoint S T)
    (hst : Avoid a S T) (hts : Avoid a T S) {x : X} (hs : Grow S a x) (ht : Grow T a x) :
    False := by
  induction hs with
  | seed hx hh =>
    cases ht with
    | seed hy _ => exact disjoint_left.mp hd hx hy
    | tail _ _ h => exact lt_asymm hh h
  | @tail i x t px hx htx ih =>
    cases ht with
    | seed _ h => exact lt_asymm htx h
    | @tail _ y _ py hy _ =>
      cases x with
      | pt p =>
        change root i = p at px
        subst p
        cases y with
        | pt q =>
          change root i = q at py
          subst q
          exact ih hy
        | mark m => exact hts.grown hy (adjacent py) hx
      | mark m =>
        cases y with
        | pt q =>
          change root i = q at py
          subst q
          exact hst.grown hx (adjacent px) hy
        | mark n =>
          obtain ⟨e,he,rfl⟩ := px
          obtain ⟨e',he',rfl⟩ := py
          obtain rfl := Option.some.inj (he.symm.trans he')
          exact ih hy

private theorem Faces.distinguish {x y : X} (h : Faces x y)
    {S T : Set X} (hs : IsOpen (base ⁻¹' S) ∧ ∀ i, IsOpen (ray i ⁻¹' S))
    (ht : IsOpen (base ⁻¹' T) ∧ ∀ i, IsOpen (ray i ⁻¹' T))
    (hx : x ∈ S) (hy : y ∈ T) (hd : Disjoint S T)
    {a : R} (ha : a < MarkerRays.ht x) (hb : a < MarkerRays.ht y)
    (hst : Avoid a S T) (hts : Avoid a T S) : False := by
  obtain ⟨z,hz,hz'⟩ := h _ _ (open_grow hs.1 hs.2) (open_grow ht.1 ht.2)
    (Grow.seed hx ha) (Grow.seed hy hb)
  exact separate hd hst hts hz hz'

private theorem mark_open (m : Mark) :
    IsOpen (base ⁻¹' {mark m}) ∧ ∀ i, IsOpen (ray i ⁻¹' {mark m}) := by
  simp [preimage,base,ray]

private theorem short (m : Mark) :
    ∃ a : R, a < ht (mark m) ∧ ∀ p, near m p → a < ht (pt p) := by
  obtain ⟨a,ha⟩ := thin (x := mark m)
  obtain ⟨b,hb⟩ := thin (x := ray m.val.1 m.val.2.1)
  obtain ⟨c,hc⟩ := thin (x := ray m.val.1 m.val.2.2)
  obtain ⟨d,hd⟩ := thin (x := pt (target m))
  refine ⟨min (min a b) (min c d), min_lt_iff.mpr (.inl (min_lt_iff.mpr (.inl ha))),?_⟩
  rintro p (rfl|rfl|rfl)
  · exact min_lt_iff.mpr (.inl (min_lt_iff.mpr (.inr hb)))
  · exact min_lt_iff.mpr (.inr (min_lt_iff.mpr (.inl hc)))
  · exact min_lt_iff.mpr (.inr (min_lt_iff.mpr (.inr hd)))

private theorem Faces.marks {m n : Mark} (h : Faces (mark m) (mark n)) : m = n := by
  by_contra hne
  obtain ⟨a,ha,ha'⟩ := short m
  obtain ⟨b,hb,hb'⟩ := short n
  apply h.distinguish (mark_open m) (mark_open n) rfl rfl
    (disjoint_singleton.mpr (mt mark.inj hne)) (min_lt_of_left_lt ha) (min_lt_of_right_lt hb)
  · intro k hk p hp
    obtain rfl := mark.inj hk
    exact ⟨(fun he ↦ by cases he), min_lt_of_left_lt (ha' _ hp)⟩
  intro k hk p hp
  obtain rfl := mark.inj hk
  exact ⟨(fun he ↦ by cases he), min_lt_of_right_lt (hb' _ hp)⟩

private theorem Faces.adj {m : Mark} {p : Ordinary} (h : Faces (mark m) (pt p)) :
    near m p := by
  by_contra hn
  let F : Set X := {ray m.val.1 m.val.2.1, ray m.val.1 m.val.2.2,pt (target m)}
  let T := Fᶜ ∩ range pt
  have aux (q : Ordinary) : pt q ∈ F ↔ near m q := by simp [F,near,ray]
  have ht : IsOpen (base ⁻¹' T) ∧ ∀ i, IsOpen (ray i ⁻¹' T) := by
    have hf : F.Finite := by simp [F]
    obtain ⟨hb,hr⟩ := open_traces hf
    suffices base ⁻¹' T = base ⁻¹' Fᶜ ∧ ∀ i, ray i ⁻¹' T = ray i ⁻¹' Fᶜ by
      exact ⟨this.1.symm ▸ hb, fun i ↦ (this.2 i).symm ▸ hr i⟩
    exact ⟨Set.ext (fun _ ↦ ⟨And.left,fun h ↦ ⟨h,_,rfl⟩⟩),
      fun _ ↦ Set.ext (fun _ ↦ ⟨And.left,fun h ↦ ⟨h,_,rfl⟩⟩)⟩
  obtain ⟨a,ha,ha'⟩ := short m
  obtain ⟨b,hb⟩ := thin (x := pt p)
  apply h.distinguish (mark_open m) ht rfl ⟨mt (aux p).mp hn,_,rfl⟩
    _ (min_lt_of_left_lt ha) (min_lt_of_right_lt hb)
  · intro k hk q hq
    obtain rfl := mark.inj hk
    exact ⟨fun he ↦ he.1 ((aux q).mpr hq), min_lt_of_left_lt (ha' _ hq)⟩
  · rintro k ⟨_,_,he⟩
    cases he
  exact disjoint_left.mpr (by rintro _ rfl ⟨_,_,he⟩; cases he)

private theorem Faces.ray_pt {i : Index} {t : R} {p : Ordinary} (h : Faces (ray i t) (pt p)) :
    line i t = p := by
  classical
  let g : Ordinary → ℝ
    | .inl _ => 0
    | .inr (j,u) => if i = j then u.val else 0
  by_contra hne
  have hg : g (line i t) ≠ g p := by
    rcases p with b|⟨j,u⟩
    · simpa [g,line] using ne_of_gt t.property
    by_cases e : i = j
    · subst j
      simpa [g,line] using show t.val ≠ u.val from
        fun e ↦ hne (congrArg (line i) (Subtype.ext e))
    simpa [g,line,e] using ne_of_gt t.property
  obtain ⟨U,V,hU,hV,hu,hv,hd⟩ := t2_separation hg
  let lift (W : Set ℝ) := pt '' (g ⁻¹' W)
  have obs {W : Set ℝ} (hw : IsOpen W) :
      IsOpen (base ⁻¹' lift W) ∧ ∀ j, IsOpen (ray j ⁻¹' lift W) := by
    have e : pt ⁻¹' lift W = g ⁻¹' W :=
      (show Function.Injective pt from fun _ _ h ↦ pt.inj h).preimage_image _
    constructor
    · change IsOpen (Sum.inl ⁻¹' (pt ⁻¹' lift W) : Set B)
      rw [e]
      exact hw.preimage (continuous_const (y := 0))
    intro j
    change IsOpen (line j ⁻¹' (pt ⁻¹' lift W))
    rw [e]
    apply hw.preimage (f := g ∘ line j)
    by_cases h : i = j
    · simpa [Function.comp_def,g,line,h] using
        (continuous_subtypeVal : Continuous (fun t : R ↦ t.val))
    simpa [Function.comp_def,g,line,h] using
      (continuous_const : Continuous (fun _ : R ↦ (0 : ℝ)))
  obtain ⟨a,ha⟩ := thin (x := ray i t)
  obtain ⟨b,hb⟩ := thin (x := pt p)
  apply h.distinguish (obs hU) (obs hV) ⟨_,hu,rfl⟩ ⟨_,hv,rfl⟩ _
    (min_lt_of_left_lt ha) (min_lt_of_right_lt hb)
  · rintro _ ⟨_,_,he⟩
    cases he
  · rintro _ ⟨_,_,he⟩
    cases he
  apply disjoint_left.mpr
  rintro _ ⟨p,hp,rfl⟩ ⟨q,hq,he⟩
  obtain rfl := pt.inj he
  exact disjoint_left.mp hd hp hq

/-! ### Propagation of fixed points

Fixing two points of a ray fixes their marker. Fixing two markers with disjoint
source intervals and the same third neighbour fixes that neighbour. Consequently
fixing one interval fixes all points off its ray, and a second application gives
the whole space. -/

private theorem fix_mark {f : X → X} (hf : Continuous f) (m : Mark)
    (ha : f (ray m.val.1 m.val.2.1) = ray m.val.1 m.val.2.1)
    (hb : f (ray m.val.1 m.val.2.2) = ray m.val.1 m.val.2.2) : f (mark m) = mark m := by
  have h : Faces (f (mark m)) (f (ray m.val.1 m.val.2.1)) :=
    (face (m := m) (.inl rfl)).map hf
  have k : Faces (f (mark m)) (f (ray m.val.1 m.val.2.2)) :=
    (face (m := m) (.inr (.inl rfl))).map hf
  rw [ha] at h
  rw [hb] at k
  generalize f (mark m) = z at *
  cases z with
  | pt p =>
    exact (m.property.ne (congrArg Prod.snd
      (Sum.inr.inj (h.symm.ray_pt.trans k.symm.ray_pt.symm)))).elim
  | mark n => exact congrArg mark (mark_unique m n h.adj k.adj).symm

private theorem fixed_off {f : X → X} (hf : Continuous f) {i : Index} {a b : R} (hab : a < b)
    (hi : ∀ t ∈ Ioo a b, f (ray i t) = ray i t) {p : Ordinary} (hp : off i p) :
    f (pt p) = pt p := by
  obtain ⟨c,hac,hcb⟩ := exists_between hab
  have step {u v : R} (hu : a ≤ u) (hv : v ≤ b) (huv : u < v) :
      ∃ m : Mark, Faces (mark m) (f (pt p)) ∧ u < m.val.2.1 ∧ m.val.2.2 < v ∧ target m = p := by
    obtain ⟨m,hi',hl,hr,he⟩ := get_mark i p hp huv
    have hl' := hu.trans_lt hl
    have hr' := hr.trans_le hv
    have hm := fix_mark hf m (hi' ▸ hi _ ⟨hl',m.property.trans hr'⟩)
      (hi' ▸ hi _ ⟨hl'.trans m.property,hr'⟩)
    refine ⟨m,?_,hl,hr,he⟩
    have h := (face (m := m) (p := p) (.inr (.inr he.symm))).map hf
    rwa [hm] at h
  obtain ⟨m,hm,_,hl,hem⟩ := step le_rfl hcb.le hac
  obtain ⟨n,hn,hr,_,hen⟩ := step hac.le le_rfl hcb
  have hlt : m.val.2.2 < n.val.2.1 := hl.trans hr
  generalize f (pt p) = z at *
  cases z with
  | mark k =>
    have e := hm.marks.trans hn.marks.symm
    subst n
    exact (lt_asymm m.property hlt).elim
  | pt q =>
    apply congrArg pt
    have left : q = p ∨ ∃ j t, q = line j t ∧ t ≤ m.val.2.2 := by
      rcases hm.adj with h|h|h
      · exact .inr ⟨_,_,h,m.property.le⟩
      · exact .inr ⟨_,_,h,le_rfl⟩
      exact .inl (h.trans hem)
    rcases left with h|⟨j,t,hq,ht⟩
    · exact h
    rcases hn.adj with h|h|h
    · exact (ht.trans_lt hlt).ne.elim (congrArg Prod.snd (Sum.inr.inj (hq.symm.trans h)))
    · exact ((ht.trans_lt hlt).trans n.property).ne.elim
        (congrArg Prod.snd (Sum.inr.inj (hq.symm.trans h)))
    exact h.trans hen

private theorem fixed_all {f : X → X} (hf : Continuous f) {i : Index} {a b : R} (hab : a < b)
    (hi : ∀ t ∈ Ioo a b, f (ray i t) = ray i t) (x : X) : f x = x := by
  have hp (p : Ordinary) : f (pt p) = pt p := by
    by_cases h : off i p
    · exact fixed_off hf hab hi h
    unfold off at h
    push Not at h
    obtain ⟨t,rfl⟩ := h
    obtain ⟨j,hj⟩ := exists_ne i
    have hj' (u : R) : off i (line j u) :=
      fun _ e ↦ hj (congrArg Prod.fst (Sum.inr.inj e))
    exact fixed_off (i := j) hf hab (fun u _ ↦ fixed_off hf hab hi (hj' u))
      (fun _ e ↦ hj (congrArg Prod.fst (Sum.inr.inj e.symm)))
  cases x with
  | pt p => exact hp p
  | mark m => exact fix_mark hf m (hp _) (hp _)

/-! ### Nonconstant self-maps must hit a ray

The space is path connected and all maps into Hausdorff spaces are constant. Away
from the rays, projection to the ordinary circle together with the marker labels
is continuous with finite fibres. -/

private theorem joined_parent {x : X} {i : Index} (hp : Parent i x) (t : R) :
    Joined x (ray i t) := by
  have h := (PathConnectedSpace.joined (0 : ℝ) t.val).map (cont_edge hp)
  simpa [edge, show 0 < t.val from t.property] using h

private theorem joined_ordinary (p : Ordinary) : Joined (pt origin) (pt p) := by
  induction p using WellFounded.induction ((measure rank).wf) with
  | h p ih =>
    rcases p with b | ⟨i, t⟩
    · by_cases h : CircleDoubledSequence.pt 1 = b
      · subst b
        exact Joined.refl _
      obtain ⟨γ, -⟩ :=
        CircleDoubledSequence.injectivelyPathConnectedSpace.exists_injective_path _ _ h
      exact (show Joined _ _ from ⟨γ⟩).map cont_base
    have h := ih (root i) (Nat.lt_succ_of_le (rank_root i))
    exact h.trans (joined_parent (show Parent i (pt (root i)) from rfl) t)

private instance : PathConnectedSpace X := by
  have aux (x : X) : Joined (pt origin) x := by
    rcases x with p | m
    · exact joined_ordinary p
    let e : Edge := ⟨(m, line m.val.1 m.val.2.1), Or.inl rfl⟩
    have hp : Parent (address e) (mark m) := ⟨e, lookup_addr e, rfl⟩
    exact (joined_ordinary (line (address e) m.val.2.1)).trans (joined_parent hp _).symm
  exact ⟨⟨pt origin⟩, fun x y ↦ (aux x).symm.trans (aux y)⟩

private theorem hausdorff_constant {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {g : X → Y} (hg : Continuous g) (x : X) : g x = g (pt origin) := by
  have he (m : Mark) (p : Ordinary) (h : near m p) : g (mark m) = g (pt p) := by
    by_contra hn
    obtain ⟨U, V, ho, hv, hu, hw, hd⟩ := t2_separation hn
    obtain ⟨z, hz, hz'⟩ := face h _ _ (ho.preimage hg) (hv.preimage hg) hu hw
    exact disjoint_left.mp hd hz hz'
  have hs (p : Ordinary) : g (pt p) = g (pt origin) := by
    obtain ⟨i, hi⟩ : ∃ i, off i p := by
      rcases p with b | ⟨i, t⟩
      · exact ⟨(0, 0), fun _ h ↦ by cases h⟩
      exact ⟨(i.1 + 1, i.2), fun _ h ↦ Nat.ne_of_lt (Nat.lt_succ_self i.1)
        (congrArg (fun x : Index × R ↦ x.1.1) (Sum.inr.inj h))⟩
    let a : R := ⟨1, zero_lt_one⟩
    have link (q : Ordinary) (hq : off i q) : g (pt q) = g (ray i a) := by
      obtain ⟨d, ⟨hd, -⟩, hh⟩ := small_color q zero_lt_one
      let b : R := ⟨a.val + d, add_pos a.property hd⟩
      let m : Mark := ⟨(i, a, b), lt_add_of_pos_right a.val hd⟩
      have ht : target m = q := by simp [target, m, b, hh, hq]
      exact (he m q (Or.inr (Or.inr ht.symm))).symm.trans (he m _ (Or.inl rfl))
    exact (link p hi).trans (link origin (fun _ h ↦ by cases h)).symm
  rcases x with p | m
  · exact hs p
  exact (he m _ (Or.inl rfl)).trans (hs _)

private def collapse : X → Circle ⊕ Mark
  | .pt (.inl b) => .inl (CircleDoubledSequence.proj b)
  | .pt (.inr _) => .inl 1
  | .mark m => .inr m

private theorem collapse_cont {f : X → X} (hf : Continuous f)
    (h : ∀ i t, ray i t ∉ range f) : Continuous (collapse ∘ f) := by
  apply continuous_def.mpr
  intro U hu
  let V := collapse ⁻¹' U ∪ ⋃ i, range (ray i)
  have ho : IsOpen V := by
    refine open_criterion ?_ ?_ (fun i _ _ _ ↦ ⟨⟨1, zero_lt_one⟩, fun t _ ↦
      Or.inr (mem_iUnion.mpr ⟨i, mem_range_self t⟩)⟩)
    · have he : base ⁻¹' V =
          (Sum.inl ∘ CircleDoubledSequence.proj : B → Circle ⊕ Mark) ⁻¹' U := by
        ext b
        simp [V, base, collapse, ray, line]
      rw [he]
      exact hu.preimage (continuous_inl.comp CircleDoubledSequence.continuous_proj)
    intro i
    have he : ray i ⁻¹' V = Set.univ := eq_univ_of_forall fun t ↦
      Or.inr (mem_iUnion.mpr ⟨i, mem_range_self t⟩)
    rw [he]
    exact isOpen_univ
  have he : (collapse ∘ f) ⁻¹' U = f ⁻¹' V := by
    ext z
    refine ⟨fun hz ↦ Or.inl hz, fun hz ↦ ?_⟩
    rcases hz with hz | hz
    · exact hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨t, ht⟩ := hi
    exact (h i t ⟨z, ht.symm⟩).elim
  rw [he]
  exact ho.preimage hf

private theorem has_ray {f : X → X} (hf : Continuous f) {u v : X} (h : f u ≠ f v) :
    ∃ (i : Index) (t : R), ray i t ∈ range f := by
  by_contra! hn
  let y := collapse (f (pt origin))
  have hc (z) (hz : z ∈ range f) : collapse z = y := by
    obtain ⟨w, rfl⟩ := hz
    exact hausdorff_constant (collapse_cont hf hn) w
  suffices hr : (range f).Finite from h
    ((isPreconnected_range hf).isDiscrete_iff_subsingleton.mp hr.isDiscrete
      (mem_range_self u) (mem_range_self v))
  have hinj : Function.Injective CircleDoubledSequence.seqPt := by
    intro m n he
    by_contra hne
    have hm : CircleDoubledSequence.twin m ∈ ({CircleDoubledSequence.twin n} : Set B)ᶜ :=
      fun h ↦ hne (CircleDoubledSequence.twin.inj h)
    obtain ⟨r, hr, hh⟩ := (CircleDoubledSequence.isOpen_iff.mp
      (isClosed_singleton.isOpen_compl : IsOpen ({CircleDoubledSequence.twin n} : Set B)ᶜ)).2 m hm
    exact hh (.twin n) (by simp [CircleDoubledSequence.proj, he, hr]) (by simp) rfl
  have ht : Function.Injective (fun n ↦ (Sum.inl (CircleDoubledSequence.seqPt n) :
      Circle ⊕ Mark)) := fun _ _ he ↦ hinj (Sum.inl.inj he)
  let S := {z : Circle | (Sum.inl z : Circle ⊕ Mark) = y}
  let T := {n : ℕ | (Sum.inl (CircleDoubledSequence.seqPt n) : Circle ⊕ Mark) = y}
  let M := {m : Mark | (Sum.inr m : Circle ⊕ Mark) = y}
  have hs : S.Finite := (finite_singleton y).preimage Sum.inl_injective.injOn
  have ht' : T.Finite := (finite_singleton y).preimage ht.injOn
  have hm : M.Finite := (finite_singleton y).preimage Sum.inr_injective.injOn
  refine ((hs.image (base ∘ CircleDoubledSequence.pt)).union
    ((ht'.image (base ∘ CircleDoubledSequence.twin)).union (hm.image mark))).subset ?_
  rintro (p | m) hz
  · rcases p with z | n
    · rcases z with z | k
      · exact Or.inl ⟨z, hc _ hz, rfl⟩
      exact Or.inr (Or.inl ⟨k, hc _ hz, rfl⟩)
    exact (hn n.1 n.2 hz).elim
  exact Or.inr (Or.inr ⟨m, hc _ hz, rfl⟩)

/-! ### Control of paths

A transversal of the rays is closed discrete, so a compact path visits only finitely
many rays. On a ray of maximal rank visited by a path, the height extended by zero
is continuous along the path. An excursion from the base back to the base would
visit a positive intermediate height twice, contradicting injectivity. -/

private theorem finite_rays {u v : X} (f : Path u v) :
    {i : Index | ∃ t, ray i t ∈ range f}.Finite := by
  classical
  let S := {i : Index | ∃ t, ray i t ∈ range f}
  let _ : Nonempty R := ⟨⟨1, zero_lt_one⟩⟩
  choose! a ha using (show ∀ i ∈ S, ∃ t, ray i t ∈ range f from fun _ hi ↦ hi)
  let g (i : Index) := ray i (a i)
  have he (i j : Index) (t : R) (h : g i = ray j t) : i = j ∧ a i = t :=
    Prod.mk.inj (Sum.inr.inj (pt.inj h))
  have hg : Function.Injective g := fun i j h ↦ (he i j _ h).1
  let K := g '' S
  have closed (L : Set X) (hl : L ⊆ K) : IsClosed L := by
    apply isOpen_compl_iff.mp
    have hx (j : Index) (t : R) (h : ray j t ∈ L) : a j = t := by
      obtain ⟨i, _, hi⟩ := hl h
      obtain ⟨rfl, h'⟩ := he i j t hi
      exact h'
    apply open_criterion
    · suffices base ⁻¹' L = ∅ by simp [this]
      apply eq_empty_of_forall_notMem
      intro b hb
      obtain ⟨i, _, hi⟩ := hl hb
      cases hi
    · intro j
      have hf : (ray j ⁻¹' L).Finite :=
        (finite_singleton (a j)).subset fun t ht ↦ (hx j t ht).symm
      exact hf.isClosed.isOpen_compl
    · exact fun j _ _ _ ↦ ⟨a j, fun t ht h ↦ ht.ne (hx j t h).symm⟩
  have hK : IsCompact K := (isCompact_range f.continuous).of_isClosed_subset
    (closed K Subset.rfl) (image_subset_iff.mpr fun i hi ↦ ha i hi)
  have hd : IsDiscrete K := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    refine ⟨(K \ {x})ᶜ, (closed _ sdiff_subset).isOpen_compl, ?_⟩
    ext y
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff]
    grind
  exact (finite_image_iff hg.injOn).mp (hK.finite hd)

private def height (i : Index) : X → ℝ
  | .pt (.inr (j,t)) => if i = j then t.val else 0
  | _ => 0

private theorem height_ray (i : Index) (t : R) : height i (ray i t) = t.val := by
  simp [ray, line, height]

private theorem height_pos {i : Index} {x : X} (h : 0 < height i x) :
    ∃ t : R, x = ray i t := by
  rcases x with (b|⟨j,t⟩)|m <;> simp [height] at h
  split at h
  · subst j
    exact ⟨t, rfl⟩
  simp at h

private def depth : X → ℕ
  | .pt p => rank p
  | .mark _ => 0

private theorem cont_height {u v : X} (f : Path u v) (i : Index)
    (h : ∀ j : Index, (∃ t, ray j t ∈ range f) → j.1 ≤ i.1) :
    Continuous (height i ∘ f) := by
  have hd (s : I) : depth (f s) ≤ i.1 + 1 := by
    obtain ⟨x, hx⟩ := (show ∃ x, f s = x from ⟨_,rfl⟩)
    rw [hx]
    rcases x with (b|⟨j,t⟩)|m
    · exact Nat.zero_le _
    · exact Nat.succ_le_succ (h j ⟨t, s, hx⟩)
    · exact Nat.zero_le _
  apply continuous_def.mpr
  intro U hu
  let W := {x : X | height i x ∈ U ∨ i.1 + 1 < depth x}
  rw [show (height i ∘ f) ⁻¹' U = f ⁻¹' W by
    ext s
    simp [W, (hd s).not_gt]]
  apply IsOpen.preimage f.continuous
  apply open_criterion
  · by_cases hz : 0 ∈ U <;> simp [W, base, height, depth, rank, hz]
  · intro j
    by_cases hj : i.1 < j.1
    · have he : ray j ⁻¹' W = Set.univ :=
        eq_univ_of_forall fun _ ↦ Or.inr (Nat.succ_lt_succ hj)
      rw [he]
      exact isOpen_univ
    · by_cases he : i = j
      · subst j
        simpa [W, preimage, height_ray, ray, line, height, depth, rank] using
          (hu.preimage (continuous_subtypeVal : Continuous (Subtype.val : R → ℝ)))
      · by_cases hz : 0 ∈ U <;> simp [W, ray, line, height, depth, rank, he, hj, hz]
  · intro j x hp hx
    by_cases hj : i.1 < j.1
    · exact ⟨⟨1, zero_lt_one⟩, fun _ _ ↦ Or.inr (Nat.succ_lt_succ hj)⟩
    have hdx : depth x ≤ i.1 := by
      cases x with
      | mark m => exact Nat.zero_le _
      | pt p =>
        change root j = p at hp
        subst p
        exact (rank_root j).trans (le_of_not_gt hj)
    have hzero : height i x = 0 := by
      rcases x with (b|⟨k,t⟩)|m
      · rfl
      · have hne : i ≠ k := by
          rintro rfl
          exact (Nat.not_succ_le_self _) hdx
        simp [height, hne]
      · rfl
    have hz := hx.resolve_right (not_lt.mpr (hdx.trans (Nat.le_succ _)))
    rw [hzero] at hz
    by_cases he : i = j
    · subst j
      obtain ⟨ε,hε,hb⟩ := Metric.isOpen_iff.mp hu 0 hz
      refine ⟨⟨ε,hε⟩, fun t ht ↦ Or.inl ?_⟩
      rw [height_ray]
      exact hb (by simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos t.property] using
        (show t.val < ε from ht))
    · exact ⟨⟨1, zero_lt_one⟩, fun t _ ↦ Or.inl (by simpa [height, ray, line, he] using hz)⟩

private theorem injective_avoids {b c : B} (f : Path (base b) (base c))
    (hf : Function.Injective f) (j : Index) (t : R) (h : ray j t ∈ range f) : False := by
  have hs := finite_rays f
  obtain ⟨i, hi, hmax⟩ := hs.toFinset.exists_max_image Prod.fst
    ⟨j, hs.mem_toFinset.mpr ⟨t, h⟩⟩
  obtain ⟨r, s, hs'⟩ := hs.mem_toFinset.mp hi
  let g := height i ∘ f
  have hg : Continuous g := cont_height f i fun k hk ↦ hmax k (hs.mem_toFinset.mpr hk)
  have hgs : g s = r.val := by rw [show g s = height i (f s) from rfl, hs', height_ray]
  have hg0 : g 0 = 0 := by rw [show g 0 = height i (f 0) from rfl, f.source]; rfl
  have hg1 : g 1 = 0 := by rw [show g 1 = height i (f 1) from rfl, f.target]; rfl
  obtain ⟨d, hd, hd'⟩ := exists_between r.property
  obtain ⟨a, ha, ha'⟩ := intermediate_value_Icc (show (0 : I) ≤ s from bot_le)
    hg.continuousOn (show d ∈ Icc (g 0) (g s) by rw [hg0, hgs]; exact ⟨hd.le, hd'.le⟩)
  obtain ⟨z, hz, hz'⟩ := intermediate_value_Icc' (show s ≤ (1 : I) from le_top)
    hg.continuousOn (show d ∈ Icc (g 1) (g s) by rw [hg1, hgs]; exact ⟨hd.le, hd'.le⟩)
  have unique (w : I) (hw : g w = d) : f w = ray i ⟨d, hd⟩ := by
    obtain ⟨t, ht⟩ := height_pos (i := i) (x := f w) (hd.trans_eq hw.symm)
    change height i (f w) = d at hw
    rw [ht, height_ray] at hw
    exact ht.trans (congrArg (ray i) (Subtype.ext hw))
  have he : a = z := hf ((unique a ha').trans (unique z hz').symm)
  have has : a = s := le_antisymm ha.2 (hz.1.trans_eq he.symm)
  exact hd'.ne (ha'.symm.trans ((congrArg g has).trans hgs))

private theorem open_full_rays {U : Set X} (hb : IsOpen (base ⁻¹' U))
    (hr : ∀ i t, ray i t ∈ U) : IsOpen U := by
  refine open_criterion hb (fun i ↦ ?_) (fun i _ _ _ ↦ ⟨⟨1,zero_lt_one⟩, fun t _ ↦ hr i t⟩)
  rw [show ray i ⁻¹' U = Set.univ from eq_univ_of_forall (hr i)]
  exact isOpen_univ

private theorem injective_stays {b c : B} (f : Path (base b) (base c))
    (hf : Function.Injective f) (s : I) : ∃ d : B, f s = base d := by
  let U := (range mark)ᶜ
  let V := (range base)ᶜ
  have hu : IsOpen U := open_full_rays (by simp [preimage, U, base])
    (by simp [U, ray])
  have hv : IsOpen V := open_full_rays (by simp [preimage, V, base])
    (by simp [V, base, ray, line])
  have h : range f ⊆ U ∪ V := by
    intro x _
    cases x with
    | pt p => exact Or.inl (by simp [U])
    | mark m => exact Or.inr (by simp [V, base])
  by_contra hn
  have h0 : (range f ∩ U).Nonempty := ⟨base b, ⟨0, f.source⟩, by simp [U, base]⟩
  have hs : (range f ∩ V).Nonempty :=
    ⟨f s, mem_range_self s, fun ⟨d, hd⟩ ↦ hn ⟨d, hd.symm⟩⟩
  obtain ⟨x, hx, hU, hV⟩ := isPreconnected_range f.continuous U V hu hv h h0 hs
  rcases x with (d|⟨j,t⟩)|m
  · exact hV ⟨d,rfl⟩
  · exact injective_avoids f hf j t hx
  · exact hU ⟨m,rfl⟩

private def broaden (W : Set B) := {x : X | ∀ b, x = base b → b ∈ W}

private theorem base_broaden (W : Set B) (b : B) : base b ∈ broaden W ↔ b ∈ W := by
  simp [broaden, base]

private theorem open_broaden {W : Set B} (hw : IsOpen W) : IsOpen (broaden W) := by
  apply open_full_rays
  · rwa [show base ⁻¹' broaden W = W from Set.ext (base_broaden W)]
  · simp [broaden, base, ray, line]

private theorem not_local : ¬ LocallyInjectivelyPathConnectedSpace X := by
  intro h
  apply CircleDoubledSequence.not_locallyInjectivelyPathConnectedSpace
  constructor
  intro b W hw hb
  obtain ⟨V, hv, hb', hsub, hV⟩ := h.exists_open (base b) _ (open_broaden hw)
    ((base_broaden W b).mpr hb)
  refine ⟨base ⁻¹' V, hv.preimage cont_base, hb',
    fun d hd ↦ (base_broaden W d).mp (hsub hd), ⟨?_⟩⟩
  intro x y hxy
  let x' : V := ⟨base x.val, x.property⟩
  let y' : V := ⟨base y.val, y.property⟩
  have hne : x' ≠ y' := by
    intro he
    exact hxy (Subtype.ext (Sum.inl.inj (pt.inj (congrArg Subtype.val he))))
  obtain ⟨p, hp⟩ := hV.exists_injective_path x' y' hne
  let f : Path (base x.val) (base y.val) := p.map continuous_subtypeVal
  have hf : Function.Injective f := Subtype.val_injective.comp hp
  choose g hg using injective_stays f hf
  have gc : Continuous g := by
    apply continuous_def.mpr
    intro S hs
    rw [show g ⁻¹' S = f ⁻¹' broaden S by
      ext t
      simp only [mem_preimage, hg, base_broaden]]
    exact (open_broaden hs).preimage f.continuous
  have hmem (t : I) : g t ∈ base ⁻¹' V := by
    change base (g t) ∈ V
    rw [← hg]
    exact (p t).property
  let q : Path x y :=
    { toFun := fun t ↦ ⟨g t, hmem t⟩
      continuous_toFun := gc.subtype_mk hmem
      source' := Subtype.ext (Sum.inl.inj (pt.inj ((hg 0).symm.trans f.source)))
      target' := Subtype.ext (Sum.inl.inj (pt.inj ((hg 1).symm.trans f.target))) }
  refine ⟨q, fun s t he ↦ hf ?_⟩
  rw [hg s, hg t]
  exact congrArg base (congrArg Subtype.val he)

/-! ### Nonconstant retractions fix an interval -/

private theorem interval {u v : X} (f : Path u v) (huv : u ≠ v) {i : Index} {t : R}
    (h : ray i t ∈ range f) :
    ∃ (j : Index) (a b : R), a < b ∧ ∀ c ∈ Ioo a b, ray j c ∈ range f := by
  obtain ⟨j, ⟨r, hr⟩, hj⟩ :=
    Set.exists_max_image _ Prod.fst (finite_rays f) ⟨i, t, h⟩
  let g := height j ∘ f
  have hg : Continuous g := cont_height f j hj
  have hpos (s : ℝ) (hs : 0 < s) (hm : s ∈ range g) :
      ray j ⟨s, hs⟩ ∈ range f := by
    obtain ⟨x, rfl⟩ := hm
    obtain ⟨a, ha⟩ := height_pos (i := j) (x := f x) hs
    have he : g x = a.val := (congrArg (height j) ha).trans (height_ray j a)
    exact ⟨x, ha.trans (congrArg (ray j) (Subtype.ext he.symm))⟩
  have hn : (range g).Nontrivial := by
    obtain ⟨x, hx⟩ := hr
    have he : g x = r.val := (congrArg (height j) hx).trans (height_ray j r)
    by_contra! heq
    have eq (y : unitInterval) : f y = ray j r := by
      have hy : g y = r.val := (heq (mem_range_self y) (mem_range_self x)).trans he
      obtain ⟨a, ha⟩ :=
        height_pos (i := j) (x := f y) (show 0 < g y from hy.symm ▸ r.property)
      have h' : g y = a.val := (congrArg (height j) ha).trans (height_ray j a)
      exact ha.trans (congrArg (ray j) (Subtype.ext (h'.symm.trans hy)))
    exact huv (f.source.symm.trans ((eq 0).trans ((eq 1).symm.trans f.target)))
  obtain ⟨a, ha, b, hb, hab⟩ := hn.exists_lt
  have hc := isPreconnected_iff_ordConnected.mp (isPreconnected_range hg)
  obtain ⟨x, hx⟩ := hr
  have he : g x = r.val := (congrArg (height j) hx).trans (height_ray j r)
  have hp : r.val ∈ range g := ⟨x, he⟩
  have hex : ∃ l u : ℝ, l ∈ range g ∧ u ∈ range g ∧ l < u ∧ 0 < u := by
    by_cases hh : 0 < b
    · exact ⟨a, b, ha, hb, hab, hh⟩
    exact ⟨b, r, hb, hp, (le_of_not_gt hh).trans_lt r.property, r.property⟩
  obtain ⟨l, u, hl, hu, hlu, hu0⟩ := hex
  obtain ⟨c, hc', hcu⟩ := exists_between (max_lt hlu hu0)
  refine ⟨j, ⟨c, (max_lt_iff.mp hc').2⟩, ⟨u, hu0⟩, hcu, fun d hd ↦ ?_⟩
  exact hpos d.val d.property (hc.out hl hu ⟨(max_lt_iff.mp hc').1.le.trans hd.1.le, hd.2.le⟩)

private theorem closed_retracts : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  by_cases h : ∀ x, f x = f (pt origin)
  · have hs : A = {f (pt origin)} := by
      apply subset_antisymm
      · exact fun x hx ↦ (show f x = x from he hx).symm.trans (h x)
      exact singleton_subset_iff.mpr (ha _)
    rw [hs]
    exact isClosed_singleton
  push Not at h
  obtain ⟨v,hv⟩ := h
  obtain ⟨i,t,u,hu⟩ := has_ray hf hv
  have hx : ∃ w, f u ≠ f w := by
    by_contra! h
    exact hv ((h v).symm.trans (h _))
  obtain ⟨w,hw⟩ := hx
  obtain ⟨p⟩ := PathConnectedSpace.joined u w
  obtain ⟨j,a,b,hab,hj⟩ := interval (p.map hf) hw
    (i := i) (t := t) ⟨0,(p.map hf).source.trans hu⟩
  have hs (c : R) (hc : c ∈ Ioo a b) : f (ray j c) = ray j c := by
    obtain ⟨s,hs⟩ := hj _ hc
    exact he (hs ▸ (show p.map hf s ∈ A from ha _))
  have hall : A = Set.univ := eq_univ_of_forall fun x ↦ fixed_all hf hab hs x ▸ ha x
  rw [hall]
  exact isClosed_univ

/-- The marker rays over the circle with a doubled sequence solve TBE-OP-11319. -/
public theorem op11319 : FrontierMined.RankedTriple0262 :=
  ⟨X, inferInstance, closed_retracts, not_local, inferInstance⟩

end

end TopologyByExample.OpenProblems.Resolved.MarkerRays
