/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Contact
public import TopologyByExample.Theorems.PlaneFixed.Follow
public import TopologyByExample.Theorems.PlaneFixed.Projection
import Mathlib.Tactic.Linarith

/-!
# The winding obstruction for two alternating tracks

Approximate tracks over the finite tree by paths in the slit plane. Extend each path
out to its two terminal punctures, avoiding the other path and the other two punctures.
Compare the changes of argument along the two extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## A finite projection still separates the tracks

For each enlarged finite family of cuts relax the two translated parts of
a track to the corresponding finite pieces. The resulting compact sets
decrease to the full track. Disjoint tracks therefore have disjoint finite
projections already at one of the relaxed stages.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {ε : ℝ}
  {F G : Finset ι} {y z : Point ι}

/-- The translated portion over a finite piece. -/
def Mark.stage (w : A.Mark ε) (F : Finset ι) :=
  shift w.label '' (w.witness ∩ A.piece F w.label)

/-- A track using only finite bank constraints. -/
def Track.stage (U : A.Track ε) (F : Finset ι) :=
  U.middle ∪ U.first.stage F ∪ U.second.stage F

theorem Mark.mem_stage (w : A.Mark ε) (F : Finset ι) : w.point ∈ w.stage F :=
  ⟨_, ⟨w.contact.mem, A.block_piece _ _ w.contact.block_mem⟩, shift_cancel' _ _⟩

theorem Mark.compact_stage (w : A.Mark ε) (F : Finset ι) : IsCompact (w.stage F) :=
  (w.contact.small.compact.inter_right (A.compact_piece F w.label).isClosed).image
    (continuous_shift _)

theorem Track.compact_stage (U : A.Track ε) (F : Finset ι) : IsCompact (U.stage F) :=
  (U.compact.union (U.first.compact_stage F)).union (U.second.compact_stage F)

theorem Mark.preconnected_stage [Countable ι] (w : A.Mark ε) (h : A.Punctures)
    (F : Finset ι) : IsPreconnected (w.stage F) :=
  (HasLifts.inter h.lift_Y w.contact.small.subset w.contact.small.compact
    w.contact.preconnected (A.piece_subset _ _) (A.compact_piece F w.label)
    (w.allowed.preconnected_piece F)).image _ (continuous_shift _).continuousOn

theorem Track.preconnected_stage [Countable ι] (U : A.Track ε) (h : A.Punctures)
    (F : Finset ι) : IsPreconnected (U.stage F) :=
  (U.connected.union _ U.left (U.first.mem_stage F) (U.first.preconnected_stage h F)).union _
    (.inl U.right) (U.second.mem_stage F) (U.second.preconnected_stage h F)

theorem Mark.stage_mono (w : A.Mark ε) (h : F ⊆ G) : w.stage G ⊆ w.stage F :=
  image_mono (inter_subset_inter_right _ (piece_mono h))

theorem Track.stage_mono (U : A.Track ε) (h : F ⊆ G) : U.stage G ⊆ U.stage F :=
  union_subset_union (union_subset_union Subset.rfl (U.first.stage_mono h)) (U.second.stage_mono h)

theorem Mark.limit (w : A.Mark ε) (h : ∀ F, y ∈ w.stage F) : y ∈ w.extent := by
  have hh (F) : shift (-w.label) y ∈ w.witness ∩ A.piece F w.label := by
    obtain ⟨x, hx, rfl⟩ := h F
    rwa [shift_cancel]
  exact ⟨_, ⟨(hh ∅).1, mem_iInter.mpr fun F ↦ (hh F).2⟩, shift_cancel' _ _⟩

theorem Track.limit (U : A.Track ε) (h : ∀ F, y ∈ U.stage F) : y ∈ U.extent := by
  classical
  by_cases hm : y ∈ U.middle
  · exact .inl (.inl hm)
  by_cases hf : ∀ F, y ∈ U.first.stage F
  · exact .inl (.inr (U.first.limit hf))
  obtain ⟨F, hf⟩ := not_forall.mp hf
  apply Or.inr
  apply U.second.limit
  intro G
  rcases h (F ∪ G) with (h' | h') | h'
  · exact (hm h').elim
  · exact (hf (U.first.stage_mono Finset.subset_union_left h')).elim
  exact U.second.stage_mono Finset.subset_union_right h'

theorem freeze_mono (h : F ⊆ G) (he : freeze G y = freeze G z) : freeze F y = freeze F z :=
  freeze_eq (show (freeze G y).1 = (freeze G z).1 from congrArg Prod.fst he)
    (fun i hi ↦ (freeze_of_mem (h hi) y).symm.trans
      ((congrArg (fun p : Point ι ↦ p.2 i) he).trans (freeze_of_mem (h hi) z)))

theorem freeze_all (h : ∀ F, freeze F y = freeze F z) : y = z := by
  refine Prod.ext (show (freeze ∅ y).1 = (freeze ∅ z).1 from congrArg Prod.fst (h _))
    (funext fun i ↦ ?_)
  classical
  have hi := Finset.mem_singleton_self i
  exact (freeze_of_mem hi y).symm.trans
    ((congrArg (fun p : Point ι ↦ p.2 i) (h _)).trans (freeze_of_mem hi z))

/-- Some finite refinement separates the finite-stage projections of disjoint tracks. -/
theorem Track.refine {U V : A.Track ε} (h : Disjoint U.extent V.extent) (F : Finset ι) :
    ∃ G, F ⊆ G ∧ Disjoint (freeze G '' U.stage G) (freeze G '' V.stage G) := by
  classical
  let S (G : Finset ι) :=
    (U.stage G ×ˢ V.stage G) ∩ {p | freeze G p.1 = freeze G p.2}
  have hc (G) : IsCompact (S G) :=
    ((U.compact_stage G).prod (V.compact_stage G)).inter_right
      (isClosed_eq ((continuous_freeze G).comp continuous_fst)
        ((continuous_freeze G).comp continuous_snd))
  have hs {G H} (h : G ⊆ H) : S H ⊆ S G :=
    fun _ hp ↦ ⟨⟨U.stage_mono h hp.1.1, V.stage_mono h hp.1.2⟩, freeze_mono h hp.2⟩
  have hd : Directed (· ⊇ ·) S := fun G H ↦
    ⟨G ∪ H, hs Finset.subset_union_left, hs Finset.subset_union_right⟩
  by_contra! hn
  have hp (G) : (S G).Nonempty := by
    obtain ⟨_, ⟨x, hx, he⟩, ⟨z, hz, he'⟩⟩ :=
      not_disjoint_iff.mp (hn (F ∪ G) Finset.subset_union_left)
    exact ⟨(x, z), hs Finset.subset_union_right (a := (x, z))
      ⟨⟨hx, hz⟩, he.trans he'.symm⟩⟩
  obtain ⟨⟨y, z⟩, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd hp hc (fun _ ↦ (hc _).isClosed)
  have he : y = z := freeze_all fun G ↦ (mem_iInter.mp hy G).2
  subst z
  exact disjoint_left.mp h (U.limit fun G ↦ (mem_iInter.mp hy G).1.1)
    (V.limit fun G ↦ (mem_iInter.mp hy G).1.2)

end Arms

end

/-! ## Extending marked tracks along their banks

Each finite-stage contact on the true tree can be followed along that tree to
a selected arm. Different finite labels give disjoint extensions, including at
branch points where their plane projections may coincide.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- An end of a track followed in its own bank to an exterior midpoint. -/
structure Extension (F : Finset ι) (M : Set (Point ι)) (b : ι → ℝ) (i : Option ι) where
  /-- Image in the finite graph closure. -/
  points : Set (Point ι)
  /-- It meets the track, is traceable and reaches the prescribed region. -/
  endPiece : EndPiece (A.graph F) M points (Prod.fst ⁻¹' A.region i)
  /-- Every point is the true lift plus the bank label and stays over
  the base or this arm. -/
  subset : points ⊆ A.bank F b '' (A.base ∪ A.arm i)

variable {A} {ε : ℝ} {F : Finset ι} {M N : Set (Point ι)} {b c : ι → ℝ}
  {i j k : Option ι} {y : Point ι}

theorem Extension.disjoint (U : A.Extension F M b i) (V : A.Extension F N c j)
    (h : Before F b c) : Disjoint U.points V.points := by
  apply disjoint_left.mpr
  intro p hp hq
  obtain ⟨x, -, he⟩ := U.subset hp
  obtain ⟨z, -, he'⟩ := V.subset hq
  obtain ⟨t, ht, e⟩ := h
  exact e.ne (bank_inj (he.trans he'.symm) t ht)

theorem Extension.away (U : A.Extension F M b i) (h : i ≠ j) (h' : i ≠ k) :
    U.points ⊆ Prod.fst ⁻¹' A.away j k := by
  intro p hp
  obtain ⟨x, hx, rfl⟩ := U.subset hp
  exact A.arm_away h h' hx

theorem Mark.extension (w : A.Mark ε) (hf : F.Nonempty)
    (h : A.Terminal F w.label i) (hm : freeze F '' w.stage F ⊆ M) :
    Nonempty (A.Extension F M w.label i) := by
  obtain ⟨x, hx, hc, hm'⟩ := w.contact.touch F
  obtain ⟨p, hp⟩ := h.join w.allowed hf hx hc
  let q (t : I) := A.bank F w.label (p t)
  have hs : range p ⊆ A.core := range_subset_iff.mpr fun t ↦ (hp t).1.1.1
  have hq : Continuous q := (A.bank_along _ _).comp p.continuous hs
  have ht : Traceable (A.graph F) (range q) := by
    refine ⟨isCompact_range hq, isPreconnected_range hq, ?_⟩
    rintro _ ⟨t, rfl⟩
    exact graph_reachable (compatible_arrival (hp t).2) hf
  refine ⟨range q, ⟨ht, ?_, ?_, (A.region_open _).preimage continuous_fst, ?_⟩, ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨t, rfl⟩ h'
    exact graph_off h' (hp t).1.2
  · have hx' : A.bank F w.label x ∈ M :=
      hm (mem_image_of_mem _ (mem_image_of_mem _ hm'))
    exact ⟨_, hx', 0, congrArg (A.bank F w.label) p.source⟩
  · exact ⟨_, ⟨1, congrArg (A.bank F w.label) p.target⟩, A.mid_region i⟩
  rintro _ ⟨t, rfl⟩
  exact mem_image_of_mem _ (hp t).1.1.2

theorem Mark.stage_below (w : A.Mark ε) (h : y ∈ w.stage F) :
    y.1 ∈ A.base ∧ freeze F y ∈ A.arrivals F := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨A.proj_Y (y := z) (w.contact.small.subset hz.1), piece_arrival hz.2⟩

theorem Track.stage_below (U : A.Track ε) (h : y ∈ U.stage F) :
    y.1 ∈ A.base ∧ freeze F y ∈ A.arrivals F := by
  rcases h with (h | h) | h
  · exact ⟨A.proj_Z (U.subset h), Z_arrival (U.subset h) _⟩
  · exact U.first.stage_below h
  exact U.second.stage_below h

/-- The central continuum in the finite graph closure. -/
def Track.projection (U : A.Track ε) (F : Finset ι) := freeze F '' U.stage F

theorem Track.traceable [Countable ι] (U : A.Track ε) (hf : F.Nonempty) (h : A.Punctures) :
    Traceable (A.graph F) (U.projection F) := by
  refine ⟨(U.compact_stage F).image (continuous_freeze F),
    (U.preconnected_stage h F).image _ (continuous_freeze F).continuousOn, ?_⟩
  rintro _ ⟨_, hy, rfl⟩
  exact graph_reachable (U.stage_below hy).2 hf

theorem Track.away (U : A.Track ε) (F : Finset ι) (i j : Option ι) :
    U.projection F ⊆ Prod.fst ⁻¹' A.away i j := by
  rintro _ ⟨_, hy, rfl⟩
  exact A.base_away _ _ (U.stage_below hy).1

theorem Track.extend_first (U : A.Track ε) (hf : F.Nonempty)
    (h : A.Terminal F U.first.label i) :
    Nonempty (A.Extension F (U.projection F) U.first.label i) :=
  U.first.extension hf h (image_mono (subset_union_right.trans subset_union_left))

theorem Track.extend_second (U : A.Track ε) (hf : F.Nonempty)
    (h : A.Terminal F U.second.label i) :
    Nonempty (A.Extension F (U.projection F) U.second.label i) :=
  U.second.extension hf h (image_mono subset_union_right)

end Arms

end

/-! ## Alternating plane paths off the finite tree

Approximate two projected tracks with their four end extensions. Since the
graph is single-valued off the tree, disjoint paths in the graph project to
disjoint paths in the plane. Keep each path away from the endpoint regions
of the other.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- Two disjoint paths off the finite tree visiting alternate endpoint regions. -/
def Crossing (F : Finset ι) (a b c d : Option ι) : Prop :=
  ∃ S T : Set ℂ, S ⊆ (A.cuts F)ᶜ ∩ A.away b d ∧ T ⊆ (A.cuts F)ᶜ ∩ A.away a c ∧
    Disjoint S T ∧ Spans S (A.region a) (A.region c) ∧ Spans T (A.region b) (A.region d)

variable {A} {ε : ℝ} {F : Finset ι} {U V : A.Track ε} {a b c d : Option ι}

theorem Alternating.crossing [Countable ι] (h : Alternating F U V) (hp : A.Punctures)
    (hs : Disjoint (U.projection F) (V.projection F))
    (ha : A.Terminal F U.first.label a) (hb : A.Terminal F V.first.label b)
    (hc : A.Terminal F U.second.label c) (hd : A.Terminal F V.second.label d) :
    A.Crossing F a b c d := by
  obtain ⟨h₁, h₂, h₃⟩ := h
  have hf := h₁.nonempty
  have h₄ := (h₁.trans h₂ V.first.allowed U.second.allowed).trans h₃
    U.second.allowed V.second.allowed
  have e₁ := ha.ne hb U.first.allowed V.first.allowed h₁
  have e₂ := hb.ne hc V.first.allowed U.second.allowed h₂
  have e₃ := hc.ne hd U.second.allowed V.second.allowed h₃
  have e₄ := ha.ne hd U.first.allowed V.second.allowed h₄
  obtain ⟨P⟩ := U.extend_first hf ha
  obtain ⟨Q⟩ := V.extend_first hf hb
  obtain ⟨R⟩ := U.extend_second hf hc
  obtain ⟨W⟩ := V.extend_second hf hd
  have u : Frame (A.graph F) (U.projection F) P.points R.points
      (Prod.fst ⁻¹' A.region a) (Prod.fst ⁻¹' A.region c) :=
    ⟨U.traceable hf hp, P.endPiece, R.endPiece⟩
  have v : Frame (A.graph F) (V.projection F) Q.points W.points
      (Prod.fst ⁻¹' A.region b) (Prod.fst ⁻¹' A.region d) :=
    ⟨V.traceable hf hp, Q.endPiece, W.endPiece⟩
  have hw : Disjoint (P.points ∪ R.points) (Q.points ∪ W.points) :=
    disjoint_union_left.mpr
      ⟨disjoint_union_right.mpr ⟨P.disjoint Q h₁, P.disjoint W h₄⟩,
        disjoint_union_right.mpr ⟨(Q.disjoint R h₂).symm, R.disjoint W h₃⟩⟩
  obtain ⟨S, T, hS, hT, hst, hP, hQ⟩ :=
    u.pair v hs hw ((A.away_open b d).preimage continuous_fst)
      (union_subset (U.away F b d) (union_subset (P.away e₁ e₄) (R.away e₂.symm e₃)))
      ((A.away_open a c).preimage continuous_fst)
      (union_subset (V.away F a c) (union_subset (Q.away e₁.symm e₂) (W.away e₄.symm e₃.symm)))
  refine ⟨Prod.fst '' S, Prod.fst '' T, ?_, ?_, ?_, hP.image continuous_fst,
    hQ.image continuous_fst⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨graph_off (hS hx).1, (hS hx).2⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨graph_off (hT hx).1, (hT hx).2⟩
  apply disjoint_left.mpr
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  have e := A.graph_injective F (hT hy).1 (hS hx).1 he
  exact disjoint_left.mp hst hx (e ▸ hy)

end Arms

end

/-! ## Comparing the two banks across a crossing

The first path and the two regions at its ends can be closed through the
finite tree. The second path then connects the other two tips off this union.
Their difference of arguments lifts on the union. Comparing the lift on the
first path to the raw increment and on the tree to the canonical increment
shows that the first path has both ends in the same bank of the other cut.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- Part of the truncated finite tree using the base and two chosen arms. -/
def closing (F : Finset ι) (a c : Option ι) :=
  (A.core ∩ (A.base ∪ A.arm a ∪ A.arm c)) ∩ A.cuts F

theorem closing_path (F : Finset ι) (a c : Option ι) : IsPathConnected (A.closing F a c) := by
  have hs := union_subset (union_subset A.base_carrier (A.arm_le a)) (A.arm_le c)
  have hx : A.root ∈ A.core ∩ (A.base ∪ A.arm a ∪ A.arm c) :=
    ⟨A.base_core A.root_base, .inl (.inl A.root_base)⟩
  have h := A.carrier_tree.meet A.core_carrier hs A.core_path (A.pair a c).path ⟨_, hx⟩
  exact A.carrier_tree.meet (inter_subset_left.trans A.core_carrier) (A.cuts_le F) h
    (A.cuts_path F) ⟨_, hx, A.root_cuts F⟩

variable {A} {a b c d : Option ι} {F : Finset ι}

theorem region_away (A : Arms (Option ι)) (hb : a ≠ b) (hd : a ≠ d) :
    A.region a ⊆ A.away b d := by
  rintro x hx (h | h)
  · exact hb (A.cell_unique (A.region_cell _ hx) (A.closure_region _ h))
  exact hd (A.cell_unique (A.region_cell _ hx) (A.closure_region _ h))

theorem Crossing.lift (h : A.Crossing F a b c d) (hab : a ≠ b) (had : a ≠ d)
    (hcb : c ≠ b) (hcd : c ≠ d) :
    ∃ S : Set ℂ, S ⊆ A.away b d ∧ IsPreconnected S ∧ A.mid a ∈ S ∧ A.mid c ∈ S ∧
      (∀ t ∈ S, t ∈ A.cuts F → t ∈ A.region a ∪ A.region c) ∧
      LiftsOn (phase (A.tip b) (A.tip d)) (S ∪ A.closing F a c) := by
  obtain ⟨T, U, ht, hu, hd, ⟨x, hx, y, hy, p, hp⟩, ⟨z, hz, w, hw, hzw⟩⟩ := h
  let S := (range p ∪ A.region a) ∪ A.region c
  let L := A.closing F a c
  have hs : S ⊆ A.away b d :=
    union_subset (union_subset ((range_subset_iff.mpr hp).trans (ht.trans inter_subset_right))
      (A.region_away hab had)) (A.region_away hcb hcd)
  have hl : L ⊆ A.away b d := by
    rintro x ⟨⟨-, hx | hx⟩, -⟩
    · exact A.arm_away hab had hx
    exact A.arm_away hcb hcd (.inr hx)
  have he : ∀ t ∈ S, t ∈ A.cuts F → t ∈ A.region a ∪ A.region c := by
    rintro t ((h | h) | h) hi
    · exact ((ht (range_subset_iff.mpr hp h)).1 hi).elim
    · exact .inl h
    exact .inr h
  have hm : IsPreconnected (range p) := isPreconnected_range p.continuous
  have h' : IsPreconnected (range p ∪ A.region a) :=
    hm.union x (show x ∈ range p from ⟨0, p.source⟩) hx (A.region_path a).isConnected.isPreconnected
  have hc : IsPreconnected S :=
    h'.union y (.inl ⟨1, p.target⟩) hy (A.region_path c).isConnected.isPreconnected
  refine ⟨S, hs, hc, .inl (.inr (A.mid_region _)), .inr (A.mid_region _), he, ?_⟩
  have hu' : U ⊆ (S ∪ L)ᶜ := by
    rintro t hm (((h | h) | h) | h)
    · exact disjoint_left.mp hd (range_subset_iff.mpr hp h) hm
    · exact A.region_not_away (.inl h) (hu hm).2
    · exact A.region_not_away (.inr h) (hu hm).2
    exact (hu hm).1 h.2
  have hr : A.region b ∪ A.region d ⊆ (S ∪ L)ᶜ :=
    fun _ hx hh ↦ A.region_not_away hx (union_subset hs hl hh)
  have hj : JoinedIn (S ∪ L)ᶜ (A.tip d) (A.tip b) :=
    (((A.region_path d).joinedIn _ (A.tip_region _) _ hw).mono
      (subset_union_right.trans hr)).trans
        ((hzw.symm.mono hu').trans (((A.region_path b).joinedIn _ hz _ (A.tip_region _)).mono
          (subset_union_left.trans hr)))
  exact shift_bearing hj

theorem Crossing.constant (h : A.Crossing F a b c d) (hab : a ≠ b) (had : a ≠ d)
    (hcb : c ≠ b) (hcd : c ≠ d) (hdb : d ≠ b) (ha : A.mid a ∈ A.cuts F)
    (hc : A.mid c ∈ A.cuts F) (hle : range (A.cut d b) ⊆ A.cuts F) :
    change (A.cut d b) (A.mid a) - A.value d b (A.mid a) =
      change (A.cut d b) (A.mid c) - A.value d b (A.mid c) := by
  obtain ⟨S, _, hs, hx, hy, he, g, hg, hg'⟩ := h.lift hab had hcb hcd
  let L := A.closing F a c
  have hm : S ⊆ (range (A.cut d b))ᶜ := by
    intro t ht ht'
    rcases he t ht (hle ht') with e | e
    · exact (A.cut_cell hdb ht' (A.region_cell _ e)).elim had hab
    exact (A.cut_cell hdb ht' (A.region_cell _ e)).elim hcd hcb
  have hh := turn_sub_const hs ((change_continuousOn (A.cut d b).continuous).mono hm)
    (hg.mono subset_union_left) (fun t ht ↦ by
      rw [change_coe (A.cut d b).continuous (hm ht), Path.target, Path.source]
      exact (hg' _ (.inl ht)).symm) hx hy
  have hl : L ⊆ A.core := fun _ hz ↦ hz.1.1
  have h₁ : A.mid a ∈ L := ⟨⟨A.mid_core _, .inl (.inr (A.mid_arm _))⟩, ha⟩
  have h₂ : A.mid c ∈ L := ⟨⟨A.mid_core _, .inr (A.mid_arm _)⟩, hc⟩
  have hk : Along L g := fun _ _ hs ↦ hg.mono (hs.trans subset_union_right)
  have hi := ((A.value_along d b).mono hl).const hk Subset.rfl (A.closing_path F a c)
    (fun t ht ↦ (A.value_coe hdb (hl ht)).trans (hg' _ (.inr ht)).symm) h₁ h₂
  linarith

end Arms

end

end TopologyByExample.PlaneFixed
